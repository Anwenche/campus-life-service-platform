import router from '@ohos.router'
import http from '@ohos.net.http'
import StorageUtil from '../common/StorageUtil'
import { API_BASE_URL } from '../common/common'

interface ProfileData {
  id: number
  name: string
  title: string
  company: string
  email: string
  phone: string
  location: string
  introduction: string
}

interface EmployeeApiResponse {
  id?: number
  username?: string
  realName?: string
  email?: string
  phone?: string
  position?: string
  avatar?: string
  departmentId?: number
  departmentName?: string
  isAdmin?: boolean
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

@Component
struct InfoItem {
  @Prop label: string = ''
  @Prop value: string = ''

  build() {
    Row() {
      Text(this.label)
        .fontSize(15)
        .fontColor("#999999")
        .width(60)

      Text(this.value || "未设置")
        .fontSize(15)
        .fontColor("#333333")
        .layoutWeight(1)
    }
    .width('100%')
  }
}

@Component
export struct ProfileContent {
  @State profile: ProfileData = {
    id: 0,
    name: "加载中...",
    title: "",
    company: "",
    email: "",
    phone: "",
    location: "",
    introduction: ""
  }

  aboutToAppear() {
    this.loadEmployeeInfo()
  }

  async loadEmployeeInfo() {
    try {
      const userInfoStr = await StorageUtil.getUserInfo()
      if (!userInfoStr) {
        this.profile.name = "请先登录"
        return
      }

      const loginData = JSON.parse(userInfoStr) as LoginResponse
      const token = await StorageUtil.getToken()
      if (!token || !loginData.userId) {
        this.profile.name = "登录信息失效"
        return
      }

      let httpRequest = http.createHttp()
      try {
        const response = await httpRequest.request(`${API_BASE_URL}/api/employees/${loginData.userId}`, {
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
          const data = JSON.parse(jsonStr) as EmployeeApiResponse

          this.profile = {
            id: data.id ?? 0,
            name: data.realName ?? data.username ?? "未知",
            title: data.position ?? "",
            company: data.departmentName ?? "",
            email: data.email ?? "",
            phone: data.phone ?? "",
            location: "",
            introduction: ""
          }
        } else {
          this.profile.name = "获取信息失败"
        }
      } finally {
        httpRequest.destroy()
      }
    } catch (error) {
      this.profile.name = "网络请求失败"
    }
  }

  build() {
    Scroll() {
      Column() {
        Column()
          .width("100%")
          .height(180)
          .backgroundColor("#1890FF")

        Column() {
          Stack() {
            Circle()
              .width(100)
              .height(100)
              .backgroundColor(Color.White)
              .shadow({
                radius: 10,
                color: "rgba(0, 0, 0, 0.1)",
                offsetX: 0,
                offsetY: 2
              })

            Text((this.profile.name || "?").charAt(0))
              .fontSize(40)
              .fontWeight(FontWeight.Bold)
              .fontColor("#1890FF")
          }
          .margin({ top: -50 })

          Text(this.profile.name)
            .fontSize(26)
            .fontWeight(FontWeight.Bold)
            .fontColor("#1A1A1A")
            .margin({ top: 16 })

          Text(this.profile.title)
            .fontSize(16)
            .fontColor("#666666")
            .margin({ top: 8 })

          Text(this.profile.company)
            .fontSize(14)
            .fontColor("#999999")
            .margin({ top: 4 })
        }
        .width("100%")
        .alignItems(HorizontalAlign.Center)

        Column() {
          InfoItem({ label: "邮箱", value: this.profile.email })
            .padding({ top: 20 })

          Divider()
            .color("#F0F0F0")
            .margin({ top: 16, bottom: 16 })

          InfoItem({ label: "电话", value: this.profile.phone })

          Divider()
            .color("#F0F0F0")
            .margin({ top: 16, bottom: 16 })

          InfoItem({ label: "地址", value: this.profile.location })
        }
        .width("90%")
        .backgroundColor(Color.White)
        .borderRadius(16)
        .padding(20)
        .margin({ top: 30 })

        Column() {
          Text("个人简介")
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor("#1A1A1A")
            .alignSelf(ItemAlign.Start)

          Text(this.profile.introduction || "未设置")
            .fontSize(15)
            .fontColor("#666666")
            .lineHeight(24)
            .margin({ top: 12 })
            .alignSelf(ItemAlign.Start)
        }
        .width("90%")
        .backgroundColor(Color.White)
        .borderRadius(16)
        .padding(20)
        .margin({ top: 20 })

        Button("编辑资料")
          .width("90%")
          .height(48)
          .fontSize(16)
          .fontColor(Color.White)
          .backgroundColor("#1890FF")
          .borderRadius(24)
          .margin({ top: 30, bottom: 40 })
          .onClick(() => {
            router.pushUrl({
              url: 'pages/EditProfile'
            })
          })
      }
      .width("100%")
    }
    .backgroundColor("#F5F5F5")
    .scrollBar(BarState.Off)
  }
}
