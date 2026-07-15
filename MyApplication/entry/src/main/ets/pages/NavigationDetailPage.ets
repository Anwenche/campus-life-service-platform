export interface NavParams {
  from?: string
  id?: number
  name?: string
  source?: string
}

@Component
export struct NavigationDetailPage {
  @Consume('navigationPageStack') pageStack: NavPathStack
  @State paramsText: string = '{}'

  build() {
    NavDestination() {
      Column({ space: 20 }) {
        Text('详情页')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)

        Text(`接收参数：${this.paramsText}`)
          .fontSize(16)
          .fontColor('#666666')

        Button('返回上一页')
          .onClick(() => {
            this.pageStack.pop()
          })

        Button('返回首页')
          .onClick(() => {
            this.pageStack.clear()
          })
      }
      .width('100%')
      .height('100%')
      .padding(20)
    }
    .title('详情页')
    .backgroundColor('#F5F5F5')
    .onReady((context: NavDestinationContext) => {
      this.paramsText = JSON.stringify(context.pathInfo.param)
    })
  }
}
