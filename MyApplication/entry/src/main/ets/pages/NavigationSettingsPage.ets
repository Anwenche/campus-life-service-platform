@Component
export struct NavigationSettingsPage {
  @Consume('navigationPageStack') pageStack: NavPathStack
  @State darkMode: boolean = false

  build() {
    NavDestination() {
      Column({ space: 20 }) {
        Text('设置页')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)

        Row() {
          Text('深色模式')
            .fontSize(18)
            .layoutWeight(1)

          Toggle({ type: ToggleType.Switch, isOn: this.darkMode })
            .onChange((value: boolean) => {
              this.darkMode = value
            })
        }
        .width('100%')
        .padding(16)
        .backgroundColor('#FFFFFF')
        .borderRadius(8)

        Column({ space: 10 }) {
          Text('导航栈信息')
            .fontSize(18)
            .fontWeight(FontWeight.Medium)

          Text(`栈大小：${this.pageStack.size()}`)
            .fontSize(14)
            .fontColor('#666666')

          Button('清空栈并返回首页')
            .width('100%')
            .backgroundColor('#FF4444')
            .onClick(() => {
              this.pageStack.clear()
            })
        }
        .width('100%')
        .padding(16)
        .backgroundColor('#FFFFFF')
        .borderRadius(8)
      }
      .width('100%')
      .height('100%')
      .padding(20)
      .backgroundColor(this.darkMode ? '#333333' : '#F5F5F5')
    }
    .title('设置页')
    .backgroundColor(this.darkMode ? '#333333' : '#F5F5F5')
  }
}
