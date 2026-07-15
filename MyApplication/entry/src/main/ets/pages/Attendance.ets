// 导入鸿蒙网络请求模块
import http from '@ohos.net.http'
// 导入本地存储工具，用于读取 token 和用户信息
import StorageUtil from '../common/StorageUtil'
// 导入接口基础地址
import { API_BASE_URL } from '../common/common'

interface LoginData {
  userId: number
}

/**
 * 后端返回的原始考勤数据格式
 * 注意：status 是数字（1:正常, 2:迟到, 3:早退, 0:旷工等）
 */
interface RawAttendanceRecord {
  id: number
  employeeId: number
  date: string         // 日期，如 "2026-07-04"
  checkIn: string      // 上班打卡时间
  checkOut: string     // 下班打卡时间
  status: number       // 状态码
}

/**
 * 前端内部使用的考勤记录类（转换后，status 为字符串）
 */
class AttendanceRecord {
  id: number = 0
  employeeId: number = 0
  checkInTime: string = ''
  checkOutTime: string = ''
  status: string = ''   // 状态字符串，如 NORMAL, LATE, PENDING 等
  date: string = ''

  constructor(
    id: number = 0,
    employeeId: number = 0,
    checkInTime: string = '',
    checkOutTime: string = '',
    status: string = '',
    date: string = ''
  ) {
    this.id = id
    this.employeeId = employeeId
    this.checkInTime = checkInTime
    this.checkOutTime = checkOutTime
    this.status = status
    this.date = date
  }
}

/**
 * 列表展示用的数据模型（最终显示用）
 * 用 @Observed 装饰，属性变化时通知 UI 更新
 */
@Observed
class AttendanceItem {
  id: number
  dateStr: string          // 格式化后的日期，如 "7月4日 周四"
  checkIn: string          // 上班时间字符串
  checkOut: string         // 下班时间字符串
  status: string           // 状态中文描述
  statusColor: string      // 状态对应的颜色

  constructor(record: AttendanceRecord) {
    this.id = record.id ?? 0
    // 格式化日期（手动解析避免时区问题）
    const weekdays = ['周日', '周一', '周二', '周三', '周四', '周五', '周六']
    let month: number, day: number, weekday: string
    if (record.date) {
      const parts = record.date.split('-')
      month = parseInt(parts[1])
      day = parseInt(parts[2])
      const d = new Date(parseInt(parts[0]), month - 1, day)
      weekday = weekdays[d.getDay()]
    } else {
      const d = new Date()
      month = d.getMonth() + 1
      day = d.getDate()
      weekday = weekdays[d.getDay()]
    }
    this.dateStr = `${month}月${day}日 ${weekday}`

    // 对于未来的日期，不显示具体时间，直接用 "--" 表示
    if (record.status === 'FUTURE') {
      this.checkIn = '--'
      this.checkOut = '--'
    } else {
      // 否则，格式化上班/下班时间，若无时间则显示 "未打卡"
      this.checkIn = record.checkInTime ? this.formatTime(record.checkInTime) : '未打卡'
      this.checkOut = record.checkOutTime ? this.formatTime(record.checkOutTime) : '未打卡'
    }

    // 根据状态字符串映射为中文和对应颜色
    switch (record.status) {
      case 'NORMAL':
        this.status = '正常'
        this.statusColor = '#52C41A'   // 绿色
        break
      case 'LATE':
        this.status = '迟到'
        this.statusColor = '#FAAD14'   // 黄色
        break
      case 'EARLY':
        this.status = '早退'
        this.statusColor = '#722ED1'   // 紫色
        break
      case 'ABSENT':
        this.status = '旷工'
        this.statusColor = '#FF4D4F'   // 红色
        break
      case 'PENDING':
        this.status = '待打卡'
        this.statusColor = '#FAAD14'   // 黄色
        break
      case 'FUTURE':
        this.status = '未到'
        this.statusColor = '#CCCCCC'   // 灰色
        break
      default:
        this.status = record.status ?? '未知'
        this.statusColor = '#999'
    }
  }

  /**
   * 从完整时间字符串中提取时:分
   * 兼容 "2026-07-04 09:05:00" 和 ISO "2026-07-04T09:05:00" 格式
   */
  private formatTime(timeStr: string): string {
    let timePart = timeStr
    if (timeStr.includes(' ')) {
      timePart = timeStr.split(' ')[1]      // 取空格后面的部分
    } else if (timeStr.includes('T')) {
      timePart = timeStr.split('T')[1]      // 取 T 后面的部分
    }
    if (timePart && timePart.length >= 5) {
      return timePart.substring(0, 5)       // 只取 HH:mm
    }
    return '未打卡'
  }
}

/**
 * 自定义数据源，实现 IDataSource 接口，供 LazyForEach 使用
 */
class AttendanceDataSource implements IDataSource {
  private dataArray: AttendanceItem[] = []
  private listeners: DataChangeListener[] = []

  // 返回数据总条数
  totalCount(): number {
    return this.dataArray.length
  }

  // 根据索引获取数据
  getData(index: number): AttendanceItem {
    return this.dataArray[index]
  }

  // 注册数据变化监听器
  registerDataChangeListener(listener: DataChangeListener): void {
    if (this.listeners.indexOf(listener) < 0) {
      this.listeners.push(listener)
    }
  }

  // 取消注册
  unregisterDataChangeListener(listener: DataChangeListener): void {
    const pos = this.listeners.indexOf(listener)
    if (pos >= 0) {
      this.listeners.splice(pos, 1)
    }
  }

  // 用新数据替换全部，并通知 LazyForEach 整体刷新
  setData(data: AttendanceItem[]): void {
    this.dataArray = data
    this.listeners.forEach(listener => {
      listener.onDataReloaded()
    })
  }
}

/**
 * 单行考勤记录子组件
 */
@Component
struct AttendanceRow {
  // 从父组件传入的单条数据
  @Prop item: AttendanceItem

  build() {
    Row() {
      // 左侧：日期（未来日期颜色变淡）
      Text(this.item.dateStr)
        .fontSize(14)
        .fontColor(this.item.status === '未到' ? '#CCCCCC' : '#333')
        .width(120)

      // 中间：上下班时间
      Column({ space: 2 }) {
        Row({ space: 4 }) {
          Text('上班')
            .fontSize(12).fontColor('#999')
          Text(this.item.checkIn)
            .fontSize(13)
            .fontColor(this.item.checkIn === '--' ? '#E8E8E8' :
              (this.item.checkIn === '未打卡' ? '#CCCCCC' : '#52C41A'))
            .fontWeight(this.item.checkIn !== '未打卡' && this.item.checkIn !== '--' ? FontWeight.Bold : FontWeight.Normal)
        }
        Row({ space: 4 }) {
          Text('下班')
            .fontSize(12).fontColor('#999')
          Text(this.item.checkOut)
            .fontSize(13)
            .fontColor(this.item.checkOut === '--' ? '#E8E8E8' :
              (this.item.checkOut === '未打卡' ? '#CCCCCC' : '#FF7A45'))
            .fontWeight(this.item.checkOut !== '未打卡' && this.item.checkOut !== '--' ? FontWeight.Bold : FontWeight.Normal)
        }
      }
      .layoutWeight(1)               // 占据剩余空间
      .alignItems(HorizontalAlign.Start)

      // 右侧：状态标签（用背景色+白字突出）
      Text(this.item.status)
        .fontSize(12)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.item.status === '未到' ? '#999999' : '#FFFFFF')
        .backgroundColor(this.item.status === '未到' ? '#F5F5F5' : this.item.statusColor)
        .padding({ left: 8, right: 8, top: 2, bottom: 2 })
        .borderRadius(4)
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
    .margin({ top: 4, bottom: 4 })
  }
}

/**
 * 考勤页面主组件
 * @Entry 表示这是一个页面入口，可被路由直接打开
 */
@Entry
@Component
export struct Attendance {
  // 懒加载数据源实例
  private dataSource: AttendanceDataSource = new AttendanceDataSource()

  // 状态变量，变化时自动刷新 UI
  @State todayDate: string = ''           // 今天日期字符串，如 "2026-07-04"
  @State todayWeekday: string = ''        // 今天星期几
  @State hasCheckedIn: boolean = false    // 今天是否已上班打卡
  @State hasCheckedOut: boolean = false   // 今天是否已下班打卡
  @State isLoading: boolean = false       // 是否正在加载数据
  @State employeeId: number = 0           // 当前登录员工的 ID
  @State token: string = ''              // 登录 token

  /**
   * 页面即将显示时触发
   */
  aboutToAppear() {
    this.initToday()
    this.initData()
  }

  /**
   * 初始化数据：先加载用户信息，再加载考勤
   * 用 async/await 保证顺序
   */
  async initData() {
    await this.loadUserInfo()            // 拿到 token 和 employeeId
    this.loadCurrentMonthAttendance()    // 然后才能加载考勤记录
  }

  /**
   * 初始化今天日期和星期
   */
  initToday() {
    const now = new Date()
    const year = now.getFullYear()
    const month = now.getMonth() + 1
    const day = now.getDate()
    const weekdays = ['周日', '周一', '周二', '周三', '周四', '周五', '周六']
    this.todayDate = `${year}-${month.toString().padStart(2, '0')}-${day.toString().padStart(2, '0')}`
    this.todayWeekday = weekdays[now.getDay()]
  }

  /**
   * 从本地存储中读取 token 和 userId（即 employeeId）
   */
  async loadUserInfo() {
    try {
      const token = await StorageUtil.getToken()
      console.log('Attendance loadUserInfo - token:', token ? '存在' : '不存在')
      if (token) {
        this.token = token
      } else {
        console.error('token 不存在，请先登录')
        return
      }

      const userInfoStr = await StorageUtil.getUserInfo()
      console.log('Attendance loadUserInfo - userInfoStr:', userInfoStr)
      if (userInfoStr) {
        const loginData = JSON.parse(userInfoStr) as LoginData
        console.log('Attendance loadUserInfo - userId:', loginData.userId)
        this.employeeId = loginData.userId ?? 0
      } else {
        console.error('userInfo 不存在，请先登录')
        return
      }
    } catch (error) {
      console.error('读取用户信息失败', error)
    }
  }

  /**
   * 获取当月考勤记录，并补全整个月的每一天
   */
  async loadCurrentMonthAttendance() {
    console.log('Attendance loadCurrentMonthAttendance - 开始加载考勤')
    console.log('Attendance loadCurrentMonthAttendance - token:', this.token ? '存在' : '不存在')
    console.log('Attendance loadCurrentMonthAttendance - employeeId:', this.employeeId)

    // 如果正在加载中，避免重复请求
    if (this.isLoading) {
      console.log('Attendance loadCurrentMonthAttendance - 正在加载中，跳过')
      return
    }
    this.isLoading = true

    try {
      // 如果没有 token 或 employeeId，则无法加载，直接返回
      if (!this.token || this.employeeId === 0) {
        console.warn('token 或 employeeId 无效，无法加载考勤')
        this.isLoading = false
        return
      }

      // 拼接请求地址：获取当月考勤
      const url = `${API_BASE_URL}/api/attendances/current-month/${this.employeeId}`
      console.log('考勤请求 URL:', url)

      // 发送 GET 请求，携带 token
      const httpRequest = http.createHttp()
      const response = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: {
          'Content-Type': 'application/json;charset=UTF-8',
          'Authorization': `Bearer ${this.token}`
        },
        connectTimeout: 10000,
        readTimeout: 10000
      })
      httpRequest.destroy()

      console.log('考勤响应码:', response.responseCode)
      if (response.responseCode === 200) {
        // 解析服务器返回的原始数据
        const jsonStr = typeof response.result === 'string' ? response.result : JSON.stringify(response.result)
        const rawRecords = JSON.parse(jsonStr) as RawAttendanceRecord[]
        console.log('考勤原始数据:', JSON.stringify(rawRecords))

        // 将原始数据放入 Map，key 为日期，方便后续查找
        const recordMap: Map<string, RawAttendanceRecord> = new Map()
        for (let i = 0; i < rawRecords.length; i++) {
          const r = rawRecords[i]
          recordMap.set(r.date, r)
        }

        // 获取当月天数
        const now = new Date()
        const year = now.getFullYear()
        const month = now.getMonth() + 1
        const daysInMonth = new Date(year, month, 0).getDate()

        // 遍历本月 1 号到最后一天，生成完整的列表
        const items: AttendanceItem[] = []
        for (let day = 1; day <= daysInMonth; day++) {
          const dateStr = `${year}-${month.toString().padStart(2, '0')}-${day.toString().padStart(2, '0')}`
          const rawRecord = recordMap.get(dateStr)

          if (rawRecord) {
            // 后端有这条记录：根据 status 数字映射为状态字符串
            // 假设后端 status 含义：1-正常, 2-迟到, 3-早退, 其他-旷工
            const statusStr = rawRecord.status === 1 ? 'NORMAL'
              : rawRecord.status === 2 ? 'LATE'
                : rawRecord.status === 3 ? 'EARLY'
                  : 'ABSENT'
            const record = new AttendanceRecord(
              rawRecord.id, rawRecord.employeeId,
              rawRecord.checkIn, rawRecord.checkOut,
              statusStr, rawRecord.date
            )
            items.push(new AttendanceItem(record))
          } else {
            // 后端没有这条记录，需要自己判断状态
            let statusStr = 'ABSENT'   // 默认过去的日期未打卡视为旷工
            if (dateStr === this.todayDate) {
              statusStr = 'PENDING'    // 今天还没打卡，显示为“待打卡”
            } else if (dateStr > this.todayDate) {
              statusStr = 'FUTURE'     // 未来的日期，显示为“未到”
            }
            const record = new AttendanceRecord(
              0, this.employeeId, '', '', statusStr, dateStr
            )
            items.push(new AttendanceItem(record))
          }
        }

        // 将生成的完整月份数据放入数据源，列表自动刷新
        this.dataSource.setData(items)

        // 检查今天是否有打卡记录，更新按钮状态
        const todayRawRecord = recordMap.get(this.todayDate)
        if (todayRawRecord) {
          this.hasCheckedIn = todayRawRecord.checkIn != null && todayRawRecord.checkIn !== ''
          this.hasCheckedOut = todayRawRecord.checkOut != null && todayRawRecord.checkOut !== ''
        } else {
          this.hasCheckedIn = false
          this.hasCheckedOut = false
        }
      } else {
        console.error('获取考勤失败，状态码:', response.responseCode)
      }
    } catch (error) {
      console.error('考勤请求异常', error)
    } finally {
      this.isLoading = false   // 无论成功或失败，都要结束 loading 状态
    }
  }

  /**
   * 通用打卡请求
   * @param action 'check-in' 或 'check-out'
   */
  async doPunch(action: string) {
    if (!this.token || this.employeeId === 0) {
      console.warn('缺少 token 或 employeeId')
      return
    }

    const url = `${API_BASE_URL}/api/attendances/${action}/${this.employeeId}`
    console.log('打卡请求 URL:', url)

    try {
      const httpRequest = http.createHttp()
      const response = await httpRequest.request(url, {
        method: http.RequestMethod.POST,      // 打卡用 POST
        header: {
          'Content-Type': 'application/json;charset=UTF-8',
          'Authorization': `Bearer ${this.token}`
        },
        connectTimeout: 10000,
        readTimeout: 10000
      })
      httpRequest.destroy()

      console.log('打卡响应码:', response.responseCode)
      if (response.responseCode === 200) {
        // 打卡成功，重新加载当月考勤，按钮状态会自动更新
        await this.loadCurrentMonthAttendance()
      } else {
        console.error('打卡失败，状态码:', response.responseCode)
      }
    } catch (error) {
      console.error('打卡请求异常', error)
    }
  }

  build() {
    Column() {
      // ========== 顶部信息区域 ==========
      Column() {
        Text('考勤打卡')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFFFFF')
          .margin({ top: 30 })

        Text(`${this.todayDate} ${this.todayWeekday}`)
          .fontSize(16)
          .fontColor('#FFFFFF')
          .opacity(0.8)
          .margin({ top: 8 })
      }
      .width('100%')
      .height(160)
      .backgroundColor('#1890FF')
      .justifyContent(FlexAlign.Center)

      // ========== 打卡按钮区域 ==========
      Row({ space: 16 }) {
        // 上班打卡按钮
        Button(this.hasCheckedIn ? '已上班打卡' : '上班打卡')
          .width('40%')
          .height(48)
          .fontSize(16)
          .fontColor(Color.White)
          .backgroundColor(this.hasCheckedIn ? '#B0B0B0' : '#52C41A')
          .borderRadius(24)
          .enabled(!this.hasCheckedIn && !this.isLoading)   // 已打卡或加载中则禁用
          .onClick(() => {
            this.doPunch('check-in')
          })

        // 下班打卡按钮
        Button(this.hasCheckedOut ? '已下班打卡' : '下班打卡')
          .width('40%')
          .height(48)
          .fontSize(16)
          .fontColor(Color.White)
          .backgroundColor(this.hasCheckedOut ? '#B0B0B0' : '#FF7A45')
          .borderRadius(24)
          .enabled(!this.hasCheckedOut && !this.isLoading)
          .onClick(() => {
            this.doPunch('check-out')
          })
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
      .margin({ top: 20, bottom: 10 })

      // 分割线
      Divider().color('#E8E8E8').margin({ top: 10, bottom: 10 })

      // ========== 当月考勤列表标题 ==========
      Row() {
        Text('本月考勤记录')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333')
          .margin({ left: 16 })
        Blank()
        Button('刷新')
          .fontSize(14)
          .fontColor('#1890FF')
          .backgroundColor(Color.Transparent)
          .margin({ right: 16 })
          .onClick(() => {
            this.loadCurrentMonthAttendance()
          })
      }
      .width('100%')
      .margin({ top: 8, bottom: 4 })

      // ========== 考勤列表 ==========
      if (this.isLoading) {
        // 加载中显示 loading 动画
        Row() {
          LoadingProgress()
            .width(30)
            .height(30)
            .color('#1890FF')
        }
        .width('100%')
        .height(100)
        .justifyContent(FlexAlign.Center)
      } else {
        // 正常显示列表
        List({ space: 8 }) {
          LazyForEach(this.dataSource, (item: AttendanceItem, index: number) => {
            ListItem() {
              AttendanceRow({ item: item })
            }
          }, (item: AttendanceItem, index: number) => `${item.id}-${index}`)
        }
        .width('90%')
        .layoutWeight(1)               // 占满剩余高度
        .padding({ left: 16, right: 16 })
        .scrollBar(BarState.Auto)
        .edgeEffect(EdgeEffect.Spring)
      }

      // 底部留一点空白
      Row()
        .width('100%')
        .height(20)
        .backgroundColor('#F5F5F5')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
