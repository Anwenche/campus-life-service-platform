import { NavParams } from './NavigationDetailPage'

interface NavigationListItem {
  id: number
  name: string
}

@Component
export struct NavigationListPage {
  @Consume('navigationPageStack') pageStack: NavPathStack

  private dataList: NavigationListItem[] = [
    { id: 1, name: '商品 A' },
    { id: 2, name: '商品 B' },
    { id: 3, name: '商品 C' },
    { id: 4, name: '商品 D' },
    { id: 5, name: '商品 E' }
  ]

  build() {
    NavDestination() {
      Column({ space: 10 }) {
        Text('列表页')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: 10 })

        List({ space: 10 }) {
          ForEach(this.dataList, (item: NavigationListItem) => {
            ListItem() {
              Row() {
                Text(item.name)
                  .fontSize(18)
                  .layoutWeight(1)

                Text('>')
                  .fontSize(18)
                  .fontColor('#CCCCCC')
              }
              .width('100%')
              .padding(16)
              .backgroundColor('#FFFFFF')
              .borderRadius(8)
              .onClick(() => {
                const params: NavParams = {
                  id: item.id,
                  name: item.name
                }
                this.pageStack.pushPathByName('Detail', params)
              })
            }
          }, (item: NavigationListItem) => `item-${item.id}`)
        }
        .width('100%')
        .layoutWeight(1)
        .padding({ left: 16, right: 16 })
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F5F5')
      .padding(20)
    }
    .title('列表页')
    .backgroundColor('#F5F5F5')
  }
}
