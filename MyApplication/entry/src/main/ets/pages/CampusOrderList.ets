import http from '@ohos.net.http'
import StorageUtil from '../common/StorageUtil'
import { API_BASE_URL } from '../common/common'

interface CampusOrderApiItem {
  id?: number | string
  orderNo?: string
  serviceName?: string
  serviceCategory?: string
  title?: string
  pickupAddress?: string
  deliveryAddress?: string
  contactPhone?: string
  fee?: number
  status?: number
  statusName?: string
  reviewed?: boolean
  rating?: number
  createdAt?: string
}

interface CampusOrderPageResponse {
  records?: CampusOrderApiItem[]
}

class CampusOrderItem {
  id: string
  orderNo: string
  serviceName: string
  serviceCategory: string
  title: string
  pickupAddress: string
  deliveryAddress: string
  fee: number
  status: number
  statusName: string
  reviewed: boolean
  rating: number
  createdAt: string

  constructor(item: CampusOrderApiItem) {
    this.id = String(item.id ?? '')
    this.orderNo = item.orderNo ?? '-'
    this.serviceName = item.serviceName ?? '校园服务'
    this.serviceCategory = item.serviceCategory ?? '校园便利'
    this.title = item.title ?? ''
    this.pickupAddress = item.pickupAddress ?? '-'
    this.deliveryAddress = item.deliveryAddress ?? '-'
    this.fee = item.fee ?? 0
    this.status = item.status ?? 1
    this.statusName = item.statusName ?? '待接单'
    this.reviewed = item.reviewed ?? false
    this.rating = item.rating ?? 0
    this.createdAt = item.createdAt ?? ''
  }
}

@Entry
@Component
struct CampusOrderList {
  @State token: string = ''
  @State orders: CampusOrderItem[] = []
  @State message: string = ''
  @State loading: boolean = false

  aboutToAppear() {
    this.loadOrders()
  }

  async loadOrders() {
    this.token = await StorageUtil.getToken()
    if (!this.token) {
      this.orders = []
      this.message = '请先登录后查看自己的校园服务订单'
      return
    }

    this.loading = true
    this.message = ''
    let httpRequest = http.createHttp()
    try {
      const response = await httpRequest.request(`${API_BASE_URL}/api/campus-service-orders/page`, {
        method: http.RequestMethod.POST,
        header: {
          'Content-Type': 'application/json;charset=UTF-8',
          'Authorization': `Bearer ${this.token}`
        },
        extraData: JSON.stringify({
          pageNum: 1,
          pageSize: 50,
          keyword: ''
        }),
        connectTimeout: 10000,
        readTimeout: 10000
      })
      if (response.responseCode === 200) {
        const jsonStr = typeof response.result === 'string' ? response.result : JSON.stringify(response.result)
        const parsed = JSON.parse(jsonStr) as CampusOrderPageResponse
        this.orders = (parsed.records ?? []).map((item: CampusOrderApiItem) => new CampusOrderItem(item))
        if (this.orders.length === 0) {
          this.message = '还没有校园服务订单，可以先去校园服务页下单'
        }
      } else {
        this.message = '订单加载失败，请检查后端是否启动'
      }
    } catch (error) {
      this.message = '订单加载失败，请检查网络或后端服务'
    } finally {
      this.loading = false
      httpRequest.destroy()
    }
  }

  statusColor(status: number): string {
    if (status === 0) {
      return '#909399'
    }
    if (status === 2) {
      return '#FA8C16'
    }
    if (status === 3) {
      return '#52C41A'
    }
    return '#1677FF'
  }

  formatTime(value: string): string {
    if (!value) {
      return '-'
    }
    return value.replace('T', ' ').substring(0, 16)
  }

  build() {
    Column() {
      Row() {
        Column() {
          Text('我的校园订单')
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.White)
          Text('查看跑腿、报修、二手交易等服务进度')
            .fontSize(13)
            .fontColor(Color.White)
            .opacity(0.85)
            .margin({ top: 8 })
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        Button('刷新')
          .fontSize(13)
          .fontColor('#1677FF')
          .backgroundColor(Color.White)
          .onClick(() => {
            this.loadOrders()
          })
      }
      .width('100%')
      .height(132)
      .padding({ left: 18, right: 18 })
      .backgroundColor('#1677FF')

      if (this.message) {
        Text(this.message)
          .fontSize(13)
          .fontColor('#8A5A00')
          .width('100%')
          .padding({ left: 16, right: 16, top: 10, bottom: 10 })
          .backgroundColor('#FFF7E6')
      }

      if (this.loading) {
        Text('正在加载订单...')
          .fontSize(15)
          .fontColor('#606266')
          .margin({ top: 24 })
      } else {
        List({ space: 12 }) {
          ForEach(this.orders, (order: CampusOrderItem) => {
            ListItem() {
              Column({ space: 8 }) {
                Row() {
                  Column() {
                    Text(order.serviceName)
                      .fontSize(17)
                      .fontWeight(FontWeight.Bold)
                      .fontColor('#1F1F1F')
                    Text(order.serviceCategory)
                      .fontSize(12)
                      .fontColor('#909399')
                      .margin({ top: 4 })
                  }
                  .alignItems(HorizontalAlign.Start)
                  .layoutWeight(1)

                  Text(order.statusName)
                    .fontSize(13)
                    .fontColor(this.statusColor(order.status))
                    .padding({ left: 10, right: 10, top: 4, bottom: 4 })
                    .backgroundColor('#F5F7FA')
                    .borderRadius(12)
                }

                Text(order.title)
                  .fontSize(15)
                  .fontColor('#303133')
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })

                Text(`取：${order.pickupAddress}`)
                  .fontSize(13)
                  .fontColor('#606266')
                Text(`送：${order.deliveryAddress}`)
                  .fontSize(13)
                  .fontColor('#606266')

                if (order.status === 3) {
                  Text(order.reviewed ? `已评价 ${order.rating}星` : '待评价')
                    .fontSize(13)
                    .fontColor(order.reviewed ? '#52C41A' : '#FA8C16')
                }

                Row() {
                  Text(order.orderNo)
                    .fontSize(12)
                    .fontColor('#909399')
                    .layoutWeight(1)
                  Text(`￥${order.fee.toFixed(2)}`)
                    .fontSize(16)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#F56C6C')
                }

                Text(this.formatTime(order.createdAt))
                  .fontSize(12)
                  .fontColor('#B0B3B8')
              }
              .width('100%')
              .padding(16)
              .backgroundColor(Color.White)
              .borderRadius(12)
            }
          }, (order: CampusOrderItem) => order.id)
        }
        .layoutWeight(1)
        .padding({ left: 12, right: 12, top: 12, bottom: 12 })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F7FA')
  }
}
