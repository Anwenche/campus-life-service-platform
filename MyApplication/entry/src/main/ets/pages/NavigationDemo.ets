import { NavigationDetailPage, NavParams } from './NavigationDetailPage'
import { NavigationListPage } from './NavigationListPage'
import { NavigationSettingsPage } from './NavigationSettingsPage'

@Entry
@Component
struct NavigationDemo {
  @Provide('navigationPageStack') pageStack: NavPathStack = new NavPathStack()

  build() {
    Navigation(this.pageStack) {
      Column({ space: 20 }) {
        Text('Navigation 导航示例')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: 20 })

        Text('本示例展示鸿蒙 Navigation 组件导航方案')
          .fontSize(14)
          .fontColor('#666666')
          .textAlign(TextAlign.Center)

        Divider().margin({ top: 10, bottom: 10 })

        Column({ space: 15 }) {
          this.NavButton('跳转到列表页', 'List', { from: '首页' })
          this.NavButton('跳转到详情页', 'Detail', { id: 100, source: 'direct' })
          this.NavButton('跳转到设置页', 'Settings', {})
        }
        .width('100%')
        .padding({ left: 20, right: 20 })

        Divider().margin({ top: 10, bottom: 10 })

        Column({ space: 15 }) {
          Text('栈管理操作')
            .fontSize(18)
            .fontWeight(FontWeight.Medium)

          Row({ space: 10 }) {
            Button('返回上一页')
              .layoutWeight(1)
              .onClick(() => {
                this.pageStack.pop()
              })

            Button('清空栈')
              .layoutWeight(1)
              .backgroundColor('#FF4444')
              .onClick(() => {
                this.pageStack.clear()
              })
          }
          .width('100%')

          Text(`当前栈大小：${this.pageStack.size()}`)
            .fontSize(14)
            .fontColor('#999999')
        }
        .width('100%')
        .padding({ left: 20, right: 20 })
      }
      .width('100%')
      .height('100%')
      .padding(20)
    }
    .navDestination(this.PageMap)
    .title('首页')
    .titleMode(NavigationTitleMode.Mini)
    .toolbarConfiguration([
      {
        value: '首页',
        action: () => {
          this.pageStack.clear()
        }
      },
      {
        value: '列表',
        action: () => {
          this.pageStack.pushPathByName('List', {} as NavParams)
        }
      },
      {
        value: '设置',
        action: () => {
          this.pageStack.pushPathByName('Settings', {} as NavParams)
        }
      }
    ])
  }

  @Builder
  PageMap(name: string, param: Object) {
    if (name === 'Detail') {
      NavigationDetailPage()
    } else if (name === 'List') {
      NavigationListPage()
    } else {
      NavigationSettingsPage()
    }
  }

  @Builder
  NavButton(title: string, pageName: string, params: NavParams) {
    Button(title)
      .width('100%')
      .height(50)
      .fontSize(16)
      .onClick(() => {
        this.pageStack.pushPathByName(pageName, params)
      })
  }
}
