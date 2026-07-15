import http from '@ohos.net.http'
import StorageUtil from '../common/StorageUtil'
import { API_BASE_URL } from '../common/common'

interface CampusServiceApiItem {
  id?: number | string
  name?: string
  category?: string
  description?: string
  basePrice?: number
  status?: number
}

interface CampusServicePageResponse {
  records?: CampusServiceApiItem[]
}

interface OrderRequest {
  serviceId: string
  title: string
  description: string
  pickupAddress: string
  deliveryAddress: string
  contactPhone: string
  fee: number
}

class CampusServiceItem {
  id: string
  name: string
  category: string
  description: string
  basePrice: number
  color: string

  constructor(id: string, name: string, category: string, description: string, basePrice: number, color: string) {
    this.id = id
    this.name = name
    this.category = category
    this.description = description
    this.basePrice = basePrice
    this.color = color
  }
}

@Entry
@Component
struct CampusService {
  @State services: CampusServiceItem[] = []
  @State token: string = ''
  @State selectedService: CampusServiceItem | null = null
  @State showOrderPanel: boolean = false
  @State orderTitle: string = ''
  @State description: string = ''
  @State pickupAddress: string = ''
  @State deliveryAddress: string = ''
  @State contactPhone: string = ''
  @State message: string = ''
  @State isSubmitting: boolean = false

  aboutToAppear() {
    this.loadServices()
  }

  async loadServices() {
    this.message = ''
    this.token = await StorageUtil.getToken()
    if (!this.token) {
      this.loadMockServices()
      this.message = '请先登录，登录后可以提交真实订单'
      return
    }

    let httpRequest = http.createHttp()
    try {
      const response = await httpRequest.request(`${API_BASE_URL}/api/campus-services?pageNum=1&pageSize=20&status=1`, {
        method: http.RequestMethod.GET,
        header: {
          'Content-Type': 'application/json;charset=UTF-8',
          'Authorization': `Bearer ${this.token}`
        },
        connectTimeout: 10000,
        readTimeout: 10000
      })

      if (response.responseCode === 200) {
        const jsonStr = typeof response.result === 'string' ? response.result : JSON.stringify(response.result)
        const parsed = JSON.parse(jsonStr) as CampusServicePageResponse
        const records = parsed.records ?? []
        this.services = records.map((item: CampusServiceApiItem, index: number) => {
          return new CampusServiceItem(
            String(item.id ?? ''),
            item.name ?? '校园服务',
            item.category ?? '校园便利',
            item.description ?? '',
            item.basePrice ?? 0,
            this.serviceColor(index)
          )
        })
      } else {
        this.loadMockServices()
        this.message = '后端暂时无法访问，当前显示演示数据'
      }
    } catch (error) {
      this.loadMockServices()
      this.message = '后端暂时无法访问，当前显示演示数据'
    } finally {
      httpRequest.destroy()
    }
  }

  loadMockServices() {
    this.services = [
      new CampusServiceItem('1', '快递代取', '跑腿配送', '从快递站代取包裹并送到宿舍楼。', 3, '#1677FF'),
      new CampusServiceItem('2', '食堂代买', '跑腿配送', '帮同学购买餐食或日用品。', 4, '#FA8C16'),
      new CampusServiceItem('3', '校园报修', '生活服务', '宿舍水电、网络、门锁等问题登记。', 0, '#13C2C2'),
      new CampusServiceItem('4', '二手交易登记', '二手交易', '发布教材、数码配件、生活用品等闲置需求。', 0, '#722ED1')
    ]
  }

  serviceColor(index: number): string {
    const colors = ['#1677FF', '#FA8C16', '#13C2C2', '#722ED1', '#52C41A', '#EB2F96']
    return colors[index % colors.length]
  }

  openOrderPanel(service: CampusServiceItem) {
    this.selectedService = service
    this.orderTitle = service.name
    this.description = ''
    this.pickupAddress = ''
    this.deliveryAddress = ''
    this.contactPhone = ''
    this.message = ''
    this.showOrderPanel = true
  }

  async submitOrder() {
    if (!this.token) {
      this.message = '请先登录后再提交订单'
      return
    }
    if (!this.selectedService || this.orderTitle.trim().length === 0) {
      this.message = '请选择服务并填写需求标题'
      return
    }

    this.isSubmitting = true
    const body: OrderRequest = {
      serviceId: this.selectedService.id,
      title: this.orderTitle,
      description: this.description,
      pickupAddress: this.pickupAddress,
      deliveryAddress: this.deliveryAddress,
      contactPhone: this.contactPhone,
      fee: this.selectedService.basePrice
    }

    let httpRequest = http.createHttp()
    try {
      const response = await httpRequest.request(`${API_BASE_URL}/api/campus-service-orders`, {
        method: http.RequestMethod.POST,
        header: {
          'Content-Type': 'application/json;charset=UTF-8',
          'Authorization': `Bearer ${this.token}`
        },
        extraData: JSON.stringify(body),
        connectTimeout: 10000,
        readTimeout: 10000
      })
      if (response.responseCode === 200) {
        this.message = '订单提交成功，请到 Web 端或后台查看处理进度'
        this.showOrderPanel = false
      } else {
        this.message = '订单提交失败，请检查后端是否启动'
      }
    } catch (error) {
      this.message = '订单提交失败，请检查网络或后端服务'
    } finally {
      this.isSubmitting = false
      httpRequest.destroy()
    }
  }

  build() {
    Stack() {
      Column() {
        Column() {
          Text('校园便利服务')
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.White)
          Text('跑腿配送、报修、二手交易，一处下单')
            .fontSize(13)
            .fontColor(Color.White)
            .opacity(0.85)
            .margin({ top: 8 })
        }
        .width('100%')
        .height(132)
        .justifyContent(FlexAlign.Center)
        .backgroundColor('#1677FF')

        if (this.message) {
          Text(this.message)
            .fontSize(13)
            .fontColor('#8A5A00')
            .width('100%')
            .padding({ left: 16, right: 16, top: 10, bottom: 10 })
            .backgroundColor('#FFF7E6')
        }

        List({ space: 12 }) {
          ForEach(this.services, (service: CampusServiceItem) => {
            ListItem() {
              Row({ space: 12 }) {
                Stack() {
                  Text(service.name.substring(0, 1))
                    .fontSize(20)
                    .fontWeight(FontWeight.Bold)
                    .fontColor(Color.White)
                }
                .width(54)
                .height(54)
                .borderRadius(14)
                .backgroundColor(service.color)

                Column({ space: 6 }) {
                  Row() {
                    Text(service.name)
                      .fontSize(17)
                      .fontWeight(FontWeight.Medium)
                      .fontColor('#222222')
                      .layoutWeight(1)
                    Text(`￥${service.basePrice.toFixed(2)}`)
                      .fontSize(15)
                      .fontWeight(FontWeight.Bold)
                      .fontColor('#F56C6C')
                  }
                  .width('100%')

                  Text(service.category)
                    .fontSize(12)
                    .fontColor('#1677FF')

                  Text(service.description)
                    .fontSize(13)
                    .fontColor('#666666')
                    .maxLines(2)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                }
                .layoutWeight(1)
              }
              .width('100%')
              .padding(14)
              .borderRadius(12)
              .backgroundColor(Color.White)
              .onClick(() => {
                this.openOrderPanel(service)
              })
            }
          }, (service: CampusServiceItem) => service.id)
        }
        .layoutWeight(1)
        .padding({ left: 14, right: 14, top: 14, bottom: 14 })
        .backgroundColor('#F5F7FA')
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F7FA')

      if (this.showOrderPanel && this.selectedService) {
        this.orderPanel()
      }
    }
  }

  @Builder
  orderPanel() {
    Stack() {
      Column()
        .width('100%')
        .height('100%')
        .backgroundColor('rgba(0, 0, 0, 0.45)')
        .onClick(() => {
          this.showOrderPanel = false
        })

      Column({ space: 12 }) {
        Text(this.selectedService!.name)
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#222222')

        TextInput({ placeholder: '需求标题', text: this.orderTitle })
          .height(44)
          .onChange((value: string) => {
            this.orderTitle = value
          })

        TextInput({ placeholder: '需求说明', text: this.description })
          .height(44)
          .onChange((value: string) => {
            this.description = value
          })

        TextInput({ placeholder: '取件地点', text: this.pickupAddress })
          .height(44)
          .onChange((value: string) => {
            this.pickupAddress = value
          })

        TextInput({ placeholder: '送达地点', text: this.deliveryAddress })
          .height(44)
          .onChange((value: string) => {
            this.deliveryAddress = value
          })

        TextInput({ placeholder: '联系电话', text: this.contactPhone })
          .height(44)
          .type(InputType.PhoneNumber)
          .onChange((value: string) => {
            this.contactPhone = value
          })

        Button(this.isSubmitting ? '提交中' : '提交订单')
          .width('100%')
          .height(46)
          .fontColor(Color.White)
          .backgroundColor('#1677FF')
          .enabled(!this.isSubmitting)
          .onClick(() => {
            this.submitOrder()
          })

        Button('取消')
          .width('100%')
          .height(42)
          .fontColor('#666666')
          .backgroundColor('#F2F3F5')
          .onClick(() => {
            this.showOrderPanel = false
          })
      }
      .width('86%')
      .padding(20)
      .borderRadius(18)
      .backgroundColor(Color.White)
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}
