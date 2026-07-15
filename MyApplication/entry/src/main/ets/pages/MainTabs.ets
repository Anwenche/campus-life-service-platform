import { ProfileContent } from '../components/ProfileContent'
import { SettingsContent } from '../components/SettingsContent'
import { SwipeableListItemContent } from '../components/SwipeableListItemContent'

@Entry
@Component
struct MainTabs {
  @State currentIndex: number = 0
  private tabsController: TabsController = new TabsController()

  build() {
    Tabs({ barPosition: BarPosition.End, controller: this.tabsController }) {
      TabContent() {
        SwipeableListItemContent()
      }
      .tabBar(this.TabBuilder('列表', 0))

      TabContent() {
        SettingsContent()
      }
      .tabBar(this.TabBuilder('设置', 1))

      TabContent() {
        ProfileContent()
      }
      .tabBar(this.TabBuilder('个人', 2))
    }
    .width('100%')
    .height('100%')
    .onChange((index: number) => {
      this.currentIndex = index
    })
  }

  @Builder
  TabBuilder(title: string, index: number) {
    Column() {
      if (index === 0) {
        Text('🏠')
          .fontSize(20)
      } else if (index === 1) {
        Text('⚙️')
          .fontSize(20)
      } else {
        Text('👤')
          .fontSize(20)
      }

      Text(title)
        .fontSize(12)
        .fontColor(this.currentIndex === index ? '#1890FF' : '#999999')
        .margin({ top: 4, bottom: 8 })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}
