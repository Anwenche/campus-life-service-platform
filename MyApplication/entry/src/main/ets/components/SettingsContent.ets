/**
 * 设置页面
 * 功能：列表式设置页，包含通知设置、主题切换、清除缓存、退出登录等
 * 演示：@State 状态管理、List 列表、Toggle 开关
 */

// 定义设置项的数据结构
interface SettingItem {
  id: string               // 唯一标识
  title: string            // 主标题
  subtitle?: string        // 副标题（可选）
  type: "toggle" | "arrow" | "button"  // 设置项类型：开关、箭头进入、按钮
  value?: boolean          // 开关的默认值（仅 type 为 toggle 时使用）
}

// 使用 @Observed 装饰的类，用于封装一组可被观察的设置状态
// 当类的属性发生变化时，会触发依赖该对象的组件更新
@Observed
class UserSettings {
  notifications: boolean = true   // 是否开启新消息通知
  darkMode: boolean = false       // 是否开启深色模式
  autoLogin: boolean = true       // 是否自动登录
}

// @Component 表示这是一个可复用的设置内容组件
@Component
export struct SettingsContent {

  // 用户设置状态，使用 @Observed 类的实例，实现深层状态监听
  @State settings: UserSettings = new UserSettings()
  // 当前缓存大小的文本（模拟数据）
  @State cacheSize: string = "12.5 MB"

  // 静态设置项列表，用于展示不同行的设置信息（本示例未完全依赖此数据驱动渲染，
  // 实际界面采用 @Builder 直接构建，此处保留数据结构供扩展参考）
  @State settingItems: SettingItem[] = [
    { id: "1", title: "新消息通知", subtitle: "接收系统消息和活动通知", type: "toggle", value: true },
    { id: "2", title: "深色模式", subtitle: "开启后界面将变为深色主题", type: "toggle", value: false },
    { id: "3", title: "自动登录", subtitle: "下次打开应用时自动登录", type: "toggle", value: true },
  ]

  // build 方法定义整个页面的 UI 结构
  build() {
    Column() {
      // ========== 顶部标题栏 ==========
      Row() {
        Text("设置")
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor("#1A1A1A")
      }
      .width("100%")
      .height(56)                          // 固定高度
      .padding({ left: 20 })
      .alignItems(VerticalAlign.Center)    // 垂直方向居中
      .backgroundColor(Color.White)

      // 分隔线
      Divider()
        .color("#F0F0F0")

      // 可滚动区域，占据剩余空间
      Scroll() {
        Column() {
          // ========== 账号信息卡片 ==========
          Column() {
            Row() {
              // 用户头像（圆形）
              Circle()
                .width(60)
                .height(60)
                .backgroundColor("#1890FF")

              // 用户名和手机号
              Column() {
                Text("张三")
                  .fontSize(18)
                  .fontWeight(FontWeight.Medium)
                  .fontColor("#1A1A1A")

                Text("138****8888")
                  .fontSize(14)
                  .fontColor("#999999")
                  .margin({ top: 4 })
              }
              .alignItems(HorizontalAlign.Start) // 内部文本左对齐
              .margin({ left: 16 })

              // 占位空白，将后面的箭头图标推到最右
              Blank()

              // 右侧箭头图标（实际可替换为进入详情页图标）
              Image($r("app.media.foreground"))
                .width(20)
                .height(20)
                .fillColor("#CCCCCC")
            }
            .width("100%")
            .padding(20)
          }
          .width("100%")
          .backgroundColor(Color.White)
          .margin({ top: 12 })               // 与上方的间距

          // ========== 通知设置分组 ==========
          Column() {
            // 分组标题
            Text("通知设置")
              .fontSize(14)
              .fontColor("#999999")
              .alignSelf(ItemAlign.Start)    // 自身左对齐
              .padding({ left: 20, top: 20, bottom: 12 })

            // 新消息通知开关（绑定 settings.notifications）
            this.settingItemToggle("新消息通知", "接收系统消息和活动通知", true, (value) => {
              this.settings.notifications = value
            })

            Divider()
              .color("#F5F5F5")
              .margin({ left: 20, right: 20 })

            // 深色模式开关（绑定 settings.darkMode）
            this.settingItemToggle("深色模式", "开启后界面将变为深色主题", false, (value) => {
              this.settings.darkMode = value
            })

            Divider()
              .color("#F5F5F5")
              .margin({ left: 20, right: 20 })

            // 自动登录开关（绑定 settings.autoLogin）
            this.settingItemToggle("自动登录", "下次打开应用时自动登录", true, (value) => {
              this.settings.autoLogin = value
            })
          }
          .width("100%")
          .backgroundColor(Color.White)
          .margin({ top: 12 })

          // ========== 通用设置分组 ==========
          Column() {
            Text("通用设置")
              .fontSize(14)
              .fontColor("#999999")
              .alignSelf(ItemAlign.Start)
              .padding({ left: 20, top: 20, bottom: 12 })

            // 清除缓存条目
            this.settingItemArrow("清除缓存", this.cacheSize, () => {
              this.clearCache()
            })

            Divider()
              .color("#F5F5F5")
              .margin({ left: 20, right: 20 })

            // 检查更新条目
            this.settingItemArrow("检查更新", "当前版本 1.0.0", () => {
              this.checkUpdate()
            })

            Divider()
              .color("#F5F5F5")
              .margin({ left: 20, right: 20 })

            // 关于我们条目
            this.settingItemArrow("关于我们", "", () => {
              // TODO: 跳转到关于页面
            })
          }
          .width("100%")
          .backgroundColor(Color.White)
          .margin({ top: 12 })

          // ========== 退出登录按钮 ==========
          Button("退出登录")
            .width("90%")
            .height(48)
            .fontSize(16)
            .fontColor("#FF4D4F")          // 危险操作红色文字
            .backgroundColor(Color.White)
            .borderRadius(24)
            .borderWidth(1)
            .borderColor("#FF4D4F")        // 红色描边
            .margin({ top: 30, bottom: 40 })
            .onClick(() => {
              this.handleLogout()
            })
        }
        .width("100%")
      }
      .backgroundColor("#F5F5F5")          // 可滚动区域背景色
      .layoutWeight(1)                      // 占据 Column 剩余空间，使 Scroll 可滚动
    }
    .width("100%")
    .height("100%")
  }

  /**
   * 构建带 Toggle 开关的设置项
   * 使用 @Builder 封装可复用的行布局
   */
  @Builder
  settingItemToggle(title: string, subtitle: string, defaultValue: boolean, onChange: (value: boolean) => void) {
    Row() {
      // 左侧文字区域
      Column() {
        Text(title)
          .fontSize(16)
          .fontColor("#1A1A1A")

        Text(subtitle)
          .fontSize(13)
          .fontColor("#999999")
          .margin({ top: 4 })
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)                     // 占据剩余水平空间

      // 右侧开关组件
      Toggle({ type: ToggleType.Switch, isOn: defaultValue })
        .selectedColor("#1890FF")          // 开启状态的滑轨颜色
        .onChange((isOn: boolean) => {
          onChange(isOn)                   // 通过回调将开关状态传递给父组件
        })
    }
    .width("100%")
    .padding({ left: 20, right: 20, top: 12, bottom: 12 })
  }

  /**
   * 构建带箭头和右侧值的设置项（可点击）
   * 使用 @Builder 封装可复用的行布局
   */
  @Builder
  settingItemArrow(title: string, value: string, onClick: () => void) {
    Row() {
      // 左侧标题
      Text(title)
        .fontSize(16)
        .fontColor("#1A1A1A")
        .layoutWeight(1)

      // 右侧值（如果提供）
      if (value) {
        Text(value)
          .fontSize(14)
          .fontColor("#999999")
          .margin({ right: 8 })
      }

      // 右侧箭头图标
      Image($r("app.media.foreground"))
        .width(16)
        .height(16)
        .fillColor("#CCCCCC")
    }
    .width("100%")
    .padding({ left: 20, right: 20, top: 14, bottom: 14 })
    .onClick(onClick)                      // 整行可点击
  }

  /**
   * 清除缓存：弹出确认对话框，模拟清空并定时恢复缓存大小
   */
  clearCache() {
    AlertDialog.show({
      title: "清除缓存",
      message: "确定要清除缓存吗？",
      primaryButton: {
        value: "取消",
        action: () => {
          // TODO: 点击取消不做任何操作
        }
      },
      secondaryButton: {
        value: "确定",
        action: () => {
          this.cacheSize = "0 B"           // 立即更新缓存大小为 0
          // 模拟延迟后重新显示缓存大小（实际项目中可重新计算）
          setTimeout(() => {
            this.cacheSize = "12.5 MB"
          }, 3000)
        }
      }
    })
  }

  /**
   * 检查更新：弹出对话框提示当前版本状态
   */
  checkUpdate() {
    AlertDialog.show({
      title: "检查更新",
      message: "当前已是最新版本",
      primaryButton: {
        value: "确定",
        action: () => {}
      }
    })
  }

  /**
   * 退出登录：弹出确认对话框，确认后执行退出逻辑
   */
  handleLogout() {
    AlertDialog.show({
      title: "退出登录",
      message: "确定要退出登录吗？",
      primaryButton: {
        value: "取消",
        action: () => {}
      },
      secondaryButton: {
        value: "确定",
        action: () => {
          // TODO: 执行退出登录逻辑（如清除 token、跳转到登录页）
        }
      }
    })
  }
}
