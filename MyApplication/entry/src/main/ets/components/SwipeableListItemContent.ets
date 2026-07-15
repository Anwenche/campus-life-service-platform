import http from '@ohos.net.http'
import StorageUtil from '../common/StorageUtil'
import { API_BASE_URL } from '../common/common'

interface NoticeApiResponse {
  id?: number
  title?: string
  content?: string
  createdAt?: string
  updatedAt?: string
}

interface NoticeResponseWrapper {
  data?: NoticeApiResponse[]
  content?: NoticeApiResponse[]
}

interface LoginResponse {
  token: string
  userId: number
  username: string
  realName: string
  email: string
  avatar: string
  departmentId: number
  position: string
  isAdmin: boolean
}

@Observed
class ListItemData {
  id: number
  title: string
  description: string
  time: string
  content: string

  constructor(id: number, title: string, description: string, time: string, content: string) {
    this.id = id
    this.title = title
    this.description = description
    this.time = time
    this.content = content
  }
}

class ListDataSource implements IDataSource {
  private dataArray: ListItemData[] = []
  private listeners: DataChangeListener[] = []

  totalCount(): number {
    return this.dataArray.length
  }

  getData(index: number): ListItemData {
    return this.dataArray[index]
  }

  registerDataChangeListener(listener: DataChangeListener): void {
    if (this.listeners.indexOf(listener) < 0) {
      this.listeners.push(listener)
    }
  }

  unregisterDataChangeListener(listener: DataChangeListener): void {
    const pos = this.listeners.indexOf(listener)
    if (pos >= 0) {
      this.listeners.splice(pos, 1)
    }
  }

  public deleteItem(index: number): void {
    this.dataArray.splice(index, 1)
    this.listeners.forEach(listener => {
      listener.onDataDelete(index)
    })
  }

  public setData(data: ListItemData[]): void {
    this.dataArray = data
    this.listeners.forEach(listener => {
      listener.onDataReloaded()
    })
  }
}

@Component
struct SwipeableListItem {
  @Prop item: ListItemData
  onItemClick?: (item: ListItemData) => void

  build() {
    Row() {
      Column({ space: 4 }) {
        Text(this.item.title)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor('#333333')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Text(this.item.description)
          .fontSize(13)
          .fontColor('#999999')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Text(this.item.time)
        .fontSize(12)
        .fontColor('#CCCCCC')
        .margin({ left: 12 })
    }
    .width('100%')
    .height(60)
    .padding({ left: 16, right: 16, top: 10, bottom: 10 })
    .backgroundColor('#FFFFFF')
    .onClick(() => {
      if (this.onItemClick) {
        this.onItemClick(this.item)
      }
    })
  }
}

@Component
export struct SwipeableListItemContent {
  private lazyDataSource: ListDataSource = new ListDataSource()
  @State totalCount: number = 0
  @State isAdmin: boolean = false
  @State showDetailDialog: boolean = false
  @State selectedNotice: ListItemData | null = null

  aboutToAppear() {
    this.loadNotices()
  }

  async loadNotices() {
    try {
      const token = await StorageUtil.getToken()
      if (!token) {
        this.loadMockData()
        return
      }

      const userInfoStr = await StorageUtil.getUserInfo()
      if (userInfoStr) {
        const loginData = JSON.parse(userInfoStr) as LoginResponse
        this.isAdmin = loginData.isAdmin ?? false
      }

      let httpRequest = http.createHttp()
      try {
        const response = await httpRequest.request(`${API_BASE_URL}/api/notices/latest?limit=100`, {
          method: http.RequestMethod.GET,
          header: {
            "Content-Type": "application/json;charset=UTF-8",
            "Authorization": `Bearer ${token}`
          },
          connectTimeout: 10000,
          readTimeout: 10000
        })

        if (response.responseCode === 200) {
          const jsonStr: string = typeof response.result === 'string'
            ? response.result
            : JSON.stringify(response.result)
          const parsed = JSON.parse(jsonStr) as NoticeApiResponse[] | NoticeResponseWrapper
          let data: NoticeApiResponse[] = []

          if (Array.isArray(parsed)) {
            data = parsed
          } else if (parsed.data && Array.isArray(parsed.data)) {
            data = parsed.data
          } else if (parsed.content && Array.isArray(parsed.content)) {
            data = parsed.content
          }

          const listItems: ListItemData[] = data.map((item: NoticeApiResponse) => {
            const date = item.createdAt ? new Date(item.createdAt) : new Date()
            const timeStr = `${date.getMonth() + 1}/${date.getDate()}`
            return new ListItemData(
              item.id ?? 0,
              item.title ?? "未命名通告",
              item.content ?? "",
              timeStr,
              item.content ?? ""
            )
          })

          this.lazyDataSource.setData(listItems)
          this.totalCount = listItems.length
        } else {
          this.loadMockData()
        }
      } finally {
        httpRequest.destroy()
      }
    } catch (error) {
      this.loadMockData()
    }
  }

  loadMockData() {
    const mockData: ListItemData[] = []
    for (let i = 0; i < 20; i++) {
      mockData.push(new ListItemData(
        i,
        `通告标题 ${i + 1}`,
        `这是第 ${i + 1} 条通告的详细内容`,
        `${Math.floor(Math.random() * 12) + 1}/${Math.floor(Math.random() * 28) + 1}`,
        `这是第 ${i + 1} 条通告的完整内容详情。\n\n可以包含多行文本，用于展示通告的具体信息。`
      ))
    }
    this.lazyDataSource.setData(mockData)
    this.totalCount = mockData.length
  }

  private handleDelete(id: number): void {
    for (let i = 0; i < this.lazyDataSource.totalCount(); i++) {
      if (this.lazyDataSource.getData(i).id === id) {
        this.lazyDataSource.deleteItem(i)
        this.totalCount = this.lazyDataSource.totalCount()
        break
      }
    }
  }

  private handleItemClick(item: ListItemData): void {
    this.selectedNotice = item
    this.showDetailDialog = true
  }

  @Builder
  renderDeleteButton(item: ListItemData) {
    if (this.isAdmin) {
      Button('删除')
        .width(80)
        .height(60)
        .backgroundColor('#FF4444')
        .fontColor('#FFFFFF')
        .fontSize(14)
        .borderRadius(0)
        .onClick(() => {
          this.handleDelete(item.id)
        })
    }
  }

  build() {
    Stack() {
      Column() {
        Row() {
          Text('通告列表')
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#333333')

          Blank()

          Text(`共 ${this.totalCount} 条`)
            .fontSize(14)
            .fontColor('#999999')
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 12, bottom: 12 })
        .backgroundColor('#FFFFFF')

        Divider()

        List({ space: 1 }) {
          LazyForEach(
            this.lazyDataSource,
            (item: ListItemData, index: number) => {
              ListItem() {
                SwipeableListItem({
                  item: item,
                  onItemClick: (item: ListItemData) => {
                    this.handleItemClick(item)
                  }
                })
              }
              .swipeAction({ end: this.renderDeleteButton(item) })
            },
            (item: ListItemData, index: number) => `item-${item.id}`
          )
        }
        .width('100%')
        .layoutWeight(1)
        .backgroundColor('#F5F5F5')
        .divider({
          strokeWidth: 1,
          color: '#EEEEEE',
          startMargin: 16,
          endMargin: 16
        })
        .scrollBar(BarState.Auto)
        .scrollBarColor('#CCCCCC')
        .scrollBarWidth(4)
        .edgeEffect(EdgeEffect.Spring)

        Row() {
          Text(this.isAdmin ? '左滑可删除通告' : '点击查看详情')
            .fontSize(12)
            .fontColor('#999999')
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
        .padding({ top: 10, bottom: 10 })
        .backgroundColor('#FFFFFF')
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F5F5')

      if (this.showDetailDialog && this.selectedNotice) {
        this.detailDialog()
      }
    }
  }

  @Builder
  detailDialog() {
    Stack() {
      Column()
        .width('100%')
        .height('100%')
        .backgroundColor('rgba(0, 0, 0, 0.5)')
        .onClick(() => {
          this.showDetailDialog = false
        })

      Column() {
        Row() {
          Text(this.selectedNotice!.title)
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#333333')
            .layoutWeight(1)

          Text(this.selectedNotice!.time)
            .fontSize(12)
            .fontColor('#999999')
        }
        .padding({ left: 20, right: 20, top: 20 })

        Divider()
          .color('#F0F0F0')

        Scroll() {
          Column() {
            Text(this.selectedNotice!.content)
              .fontSize(15)
              .fontColor('#666666')
              .lineHeight(24)
              .padding({ left: 20, right: 20, top: 16, bottom: 16 })
          }
        }
        .layoutWeight(1)

        Button('关闭')
          .width('90%')
          .height(48)
          .fontSize(16)
          .fontColor(Color.White)
          .backgroundColor('#1890FF')
          .borderRadius(24)
          .margin({ bottom: 20 })
          .onClick(() => {
            this.showDetailDialog = false
          })
      }
      .width('85%')
      .height('60%')
      .backgroundColor(Color.White)
      .borderRadius(16)
    }
    .width('100%')
    .height('100%')
    .alignContent(Alignment.Center)
  }
}
