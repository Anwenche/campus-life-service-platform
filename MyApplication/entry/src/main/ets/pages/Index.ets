import router from '@ohos.router'

interface NavItem {
  title: string
  pagePath: string
  color: string
}

@Entry
@Component
struct Index {
  @State navItems: NavItem[] = [
    {
      title: '登录页面',
      pagePath: 'pages/Login',
      color: '#52C41A'
    },
    {
      title: '设置页面',
      pagePath: 'pages/Settings',
      color: '#FA8C16'
    },
    {
      title: '个人名片',
      pagePath: 'pages/Profile',
      color: '#1890FF'
    },
    {
      title: 'List组件',
      pagePath: 'pages/SwipeableListItem',
      color: '#8900EE'
    },
    {
      title: 'Tabs导航',
      pagePath: 'pages/MainTabs',
      color: '#FF6640'
    },
    {
      title: '组件复用',
      pagePath: 'pages/ComponentReuse',
      color: '#13C2C2'
    },
    {
      title: 'Navigation导航',
      pagePath: 'pages/NavigationDemo',
      color: '#2F54EB'
    },
    {
      title: '文章列表',
      pagePath: 'pages/ArticleList',
      color: '#EB2F96'
    },
    {
      title: '考勤打卡',
      pagePath: 'pages/Attendance',
      color: '#FA8C16'
    },
    {
      title: '校园服务',
      pagePath: 'pages/CampusService',
      color: '#1677FF'
    },
    {
      title: '我的订单',
      pagePath: 'pages/CampusOrderList',
      color: '#52C41A'
    }
  ]

  build() {
    Column() {
      ForEach(this.navItems, (item: NavItem) => {
        Row() {
          Circle()
            .width(40)
            .height(40)
            .backgroundColor(item.color)

          Text(item.title)
            .fontSize(16)
            .fontColor('#1A1A1A')
            .margin({ left: 12 })
        }
        .width('100%')
        .padding({
          left: 20,
          right: 20,
          top: 16,
          bottom: 16
        })
        .onClick(() => {
          router.pushUrl({ url: item.pagePath })
        })
        .backgroundColor(Color.White)

        Divider().color('#F5F5F5')
      })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
