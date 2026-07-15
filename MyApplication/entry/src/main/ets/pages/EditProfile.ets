/**
 * 编辑个人资料页面
 * 功能：接收名片页传递的个人数据，提供可编辑表单，
 *       包含表单验证、保存状态管理和数据回传
 * 演示：router 路由参数接收与返回、表单验证、@Builder 参数化复用
 */

import router from '@ohos.router'

const PROFILE_KEY = 'profileData'

interface ProfileData {
  name: string
  title: string
  company: string
  email: string
  phone: string
  location: string
  introduction: string
}

@Entry
@Component
struct EditProfile {
  // 编辑表单数据状态，初始为空字符串，将从路由参数中填充
  @State profile: ProfileData = {
    name: '', title: '', company: '', email: '',
    phone: '', location: '', introduction: ''
  }

  // 是否正在保存中，用于按钮加载态和禁用控制
  @State isSaving: boolean = false

  // 表单验证错误提示信息，非空时显示错误文本
  @State errorMessage: string = ''

  aboutToAppear() {
    const stored = AppStorage.get<ProfileData>(PROFILE_KEY)
    if (stored && stored.name) {
      this.profile = this.copyProfile(stored)
    } else {
      this.profile = {
        name: '张三',
        title: 'HarmonyOS 开发工程师',
        company: '华为技术有限公司',
        email: 'zhangsan@huawei.com',
        phone: '138****8888',
        location: '深圳市南山区',
        introduction: '热爱技术，专注于鸿蒙应用开发。'
      }
    }
  }

  build() {
    Column() {
      // ========== 顶部导航栏 ==========
      Row() {
        // 返回按钮，纯文字样式，点击调用 router.back 返回上一页
        Button() {
          Text('返回')
            .fontSize(16)
            .fontColor('#1890FF')
        }
        .width(60)
        .height(36)
        .backgroundColor(Color.White)
        .borderRadius(18)
        .onClick(() => {
          router.back()
        })

        // 页面标题
        Text('编辑资料')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#1A1A1A')

        // 右侧占位，保证标题居中
        Blank()
      }
      .width('100%')
      .height(56)
      .padding({ left: 16, right: 16 })
      .backgroundColor(Color.White)
      .justifyContent(FlexAlign.SpaceBetween)   // 两端对齐
      .alignItems(VerticalAlign.Center)         // 垂直居中

      // ========== 表单区域 ==========
      Scroll() {
        Column() {
          // 表单卡片，白色圆角容器
          Column() {
            // 姓名输入（必填项，带红色星号）
            this.inputItem('姓名', this.profile.name, (value: string) => {
              this.profile.name = value
              this.errorMessage = ''           // 输入时清除错误提示
            }, true)                            // required = true

            // 职位输入
            this.inputItem('职位', this.profile.title, (value: string) => {
              this.profile.title = value
            })

            // 公司输入
            this.inputItem('公司', this.profile.company, (value: string) => {
              this.profile.company = value
            })

            // 邮箱输入（带占位提示）
            this.inputItem('邮箱', this.profile.email, (value: string) => {
              this.profile.email = value
            }, false, '请输入邮箱地址')

            // 电话输入
            this.inputItem('电话', this.profile.phone, (value: string) => {
              this.profile.phone = value
            }, false, '请输入手机号码')

            // 位置输入
            this.inputItem('位置', this.profile.location, (value: string) => {
              this.profile.location = value
            })

            // 个人简介（多行文本输入框）
            Column() {
              Text('个人简介')
                .fontSize(14)
                .fontColor('#666666')
                .alignSelf(ItemAlign.Start)
                .margin({ bottom: 8 })

              // 多行文本输入框，通过 height 扩展输入区域
              TextInput({ text: this.profile.introduction, placeholder: '请介绍一下你自己...' })
                .width('100%')
                .height(120)                   // 较高的输入区域，支持多行输入
                .fontSize(16)
                .backgroundColor('#F5F5F5')
                .borderRadius(8)
                .padding(12)
                .onChange((value: string) => {
                  this.profile.introduction = value
                })
            }
            .width('100%')
            .margin({ top: 16 })

            // 错误提示文本，仅在 errorMessage 非空时可见
            Text(this.errorMessage)
              .fontSize(12)
              .fontColor('#FF4D4F')
              .margin({ top: 16 })
              .visibility(this.errorMessage ? Visibility.Visible : Visibility.None)

            // 保存按钮
            Button(this.isSaving ? '保存中...' : '保存')
              .width('100%')
              .height(48)
              .fontSize(16)
              .fontColor(Color.White)
              // 根据表单有效性动态改变背景色
              .backgroundColor(this.isFormValid() ? '#1890FF' : '#CCCCCC')
              .borderRadius(24)
              .margin({ top: 24 })
              // 表单无效或正在保存时禁用按钮
              .enabled(this.isFormValid() && !this.isSaving)
              .onClick(() => {
                this.handleSave()
              })
          }
          .width('100%')
          .backgroundColor(Color.White)
          .borderRadius(16)
          .padding(24)
          .margin({ top: 16 })
        }
        .width('100%')
        .padding({ left: 16, right: 16 })
      }
      .width('100%')
      .flexGrow(1)                              // 占据剩余空间，确保滚动区域正常工作
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  /**
   * 构建带标签的输入项
   * @param label 字段标签文本
   * @param value 当前输入值
   * @param onChange 输入变化回调
   * @param required 是否必填（显示红色星号）
   * @param placeholder 输入框占位文本（可选）
   */
  @Builder
  inputItem(label: string, value: string, onChange: (value: string) => void, required: boolean = false, placeholder?: string) {
    Column() {
      // 标签行，可包含必填星号
      Row() {
        Text(label)
          .fontSize(14)
          .fontColor('#666666')
        // 如果是必填项，显示红色星号
        if (required) {
          Text('*')
            .fontSize(14)
            .fontColor('#FF4D4F')
        }
      }
      .alignSelf(ItemAlign.Start)
      .margin({ bottom: 8 })

      // 输入框
      TextInput({ text: value, placeholder: placeholder || `请输入${label}` })
        .width('100%')
        .height(48)
        .fontSize(16)
        .backgroundColor('#F5F5F5')
        .borderRadius(8)
        .padding({ left: 12, right: 12 })
        .onChange(onChange)
    }
    .width('100%')
    // 第一个输入项（姓名）不需要上边距，其余项添加 16px 间距
    .margin({ top: label === '姓名' ? 0 : 16 })
  }

  /**
   * 表单有效性验证
   * 当前仅要求姓名非空，实际项目中可扩展邮箱、电话格式校验
   */
  isFormValid(): boolean {
    return this.profile.name.trim().length > 0
  }

  handleSave() {
    if (!this.isFormValid()) {
      this.errorMessage = '请填写必填项'
      return
    }

    this.isSaving = true

    setTimeout(() => {
      this.isSaving = false
      AppStorage.setOrCreate(PROFILE_KEY, this.copyProfile(this.profile))
      router.back()
    }, 1000)
  }

  copyProfile(src: ProfileData): ProfileData {
    return {
      name: src.name,
      title: src.title,
      company: src.company,
      email: src.email,
      phone: src.phone,
      location: src.location,
      introduction: src.introduction
    }
  }
}