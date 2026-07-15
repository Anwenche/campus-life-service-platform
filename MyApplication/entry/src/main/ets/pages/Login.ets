/**
 * 登录页面
 * 功能：调用 CSI 后端登录接口，获取 token 和用户信息
 * 演示：@State 状态管理、TextInput 输入框、Button 按钮、http 网络请求
 */
import http from '@ohos.net.http'
import router from '@ohos.router'
import StorageUtil from '../common/StorageUtil'
import { API_BASE_URL } from '../common/common'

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

@Entry
@Component
struct Login {
  @State username: string = "Anwenche"
  @State password: string = "123456"
  @State isLoading: boolean = false
  @State errorMessage: string = ""
  @State isLoggedIn: boolean = false
  @State loginData: LoginResponse | null = null

  build() {
    Stack() {
      Column()
        .width("100%")
        .height("100%")
        .backgroundColor("#F5F5F5")

      Column() {
        Column()
          .height(80)

        Column() {
          Circle()
            .width(80)
            .height(80)
            .backgroundColor("#1890FF")

          Text("CSI员工之家")
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
            .fontColor("#1A1A1A")
            .margin({ top: 20 })

          Text("欢迎登录")
            .fontSize(14)
            .fontColor("#999999")
            .margin({ top: 8 })
        }
        .margin({ top: 40 })

        Column() {
          Column() {
            Text("用户名")
              .fontSize(14)
              .fontColor("#666666")
              .alignSelf(ItemAlign.Start)

            TextInput({ placeholder: "请输入用户名", text: this.username })
              .height(48)
              .fontSize(16)
              .backgroundColor("#F5F5F5")
              .borderRadius(8)
              .margin({ top: 8 })
              .onChange((value: string) => {
                this.username = value
                this.errorMessage = ""
              })
          }

          Column() {
            Text("密码")
              .fontSize(14)
              .fontColor("#666666")
              .alignSelf(ItemAlign.Start)
              .margin({ top: 20 })

            TextInput({ placeholder: "请输入密码", text: this.password })
              .height(48)
              .fontSize(16)
              .type(InputType.Password)
              .backgroundColor("#F5F5F5")
              .borderRadius(8)
              .margin({ top: 8 })
              .onChange((value: string) => {
                this.password = value
                this.errorMessage = ""
              })
          }

          Text(this.errorMessage)
            .fontSize(12)
            .fontColor("#FF4D4F")
            .margin({ top: 16 })
            .visibility(this.errorMessage ? Visibility.Visible : Visibility.None)

          Button(this.isLoading ? "登录中..." : "登录")
            .width("100%")
            .height(48)
            .fontSize(16)
            .fontColor(Color.White)
            .backgroundColor(this.isFormValid() ? "#1890FF" : "#CCCCCC")
            .borderRadius(24)
            .margin({ top: 30 })
            .enabled(this.isFormValid() && !this.isLoading)
            .onClick(() => {
              this.handleLogin()
            })

          Row() {
            Text("测试账号：")
              .fontSize(14)
              .fontColor("#999999")

            Text("Anwenche / 123456")
              .fontSize(14)
              .fontColor("#1890FF")
          }
          .margin({ top: 20 })
        }
        .width("85%")
        .backgroundColor(Color.White)
        .borderRadius(16)
        .padding(24)
        .margin({ top: 50 })
      }
      .width("100%")
      .height("100%")

      if (this.isLoggedIn) {
        this.loginSuccessView()
      }
    }
    .width("100%")
    .height("100%")
  }

  isFormValid(): boolean {
    return this.username.trim().length > 0 && this.password.trim().length > 0
  }

  async handleLogin() {
    if (!this.isFormValid()) {
      this.errorMessage = "请输入用户名和密码"
      return
    }

    this.isLoading = true
    this.errorMessage = ""

    let httpRequest = http.createHttp()
    try {
      const response = await httpRequest.request(`${API_BASE_URL}/api/auth/login`, {
        method: http.RequestMethod.POST,
        header: {
          'Content-Type': 'application/json;charset=UTF-8'
        },
        extraData: JSON.stringify({
          username: this.username.trim(),
          password: this.password
        }),
        expectDataType: http.HttpDataType.STRING,
        connectTimeout: 10000,
        readTimeout: 10000
      })

      if (response.responseCode === 200) {
        const responseText: string = typeof response.result === 'string'
          ? response.result
          : JSON.stringify(response.result)
        const result: LoginResponse = JSON.parse(responseText) as LoginResponse

        if (result.token && typeof result.token === 'string' && result.token.length > 0) {
          this.loginData = result
          await StorageUtil.setToken(result.token)
          await StorageUtil.setUserInfo(JSON.stringify(result))
          this.isLoggedIn = true
          this.getUIContext().getPromptAction().showToast({
            message: "登录成功",
            duration: 1500
          })
        } else {
          this.errorMessage = "登录失败：后端没有返回 token"
        }
      } else {
        this.errorMessage = `登录失败，状态码：${response.responseCode}`
      }
    } catch (error) {
      this.errorMessage = "网络请求失败，请检查后端服务是否启动"
    } finally {
      this.isLoading = false
      httpRequest.destroy()
    }
  }

  @Builder
  loginSuccessView() {
    Stack() {
      Column()
        .width("100%")
        .height("100%")
        .backgroundColor("rgba(0, 0, 0, 0.5)")

      Column() {
        Circle()
          .width(80)
          .height(80)
          .backgroundColor("#52C41A")

        Text("登录成功")
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor("#1A1A1A")
          .margin({ top: 20 })

        Text(`欢迎你，${this.loginData?.realName || this.username}`)
          .fontSize(16)
          .fontColor("#666666")
          .margin({ top: 10 })

        Text(`职位：${this.loginData?.position || "未填写"}`)
          .fontSize(14)
          .fontColor("#999999")
          .margin({ top: 8 })

        Button("进入首页")
          .width(200)
          .height(48)
          .fontSize(16)
          .fontColor(Color.White)
          .backgroundColor("#1890FF")
          .borderRadius(24)
          .margin({ top: 30 })
          .onClick(() => {
            router.pushUrl({ url: "pages/Index" })
          })

        Button("重新登录")
          .width(200)
          .height(48)
          .fontSize(16)
          .fontColor("#666666")
          .backgroundColor("#F5F5F5")
          .borderRadius(24)
          .margin({ top: 16 })
          .onClick(async () => {
            await StorageUtil.clearAll()
            this.isLoggedIn = false
            this.loginData = null
            this.username = ""
            this.password = ""
            this.errorMessage = ""
          })
      }
      .width("80%")
      .backgroundColor(Color.White)
      .borderRadius(20)
      .padding(40)
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Center)
    }
    .width("100%")
    .height("100%")
    .alignContent(Alignment.Center)
  }
}
