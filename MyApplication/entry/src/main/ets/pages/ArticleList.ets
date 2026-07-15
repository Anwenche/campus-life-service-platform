import http from '@ohos.net.http'
import StorageUtil from '../common/StorageUtil'
import { API_BASE_URL } from '../common/common'

interface ArticleApiResponse {
  id?: number
  title?: string
  content?: string
  summary?: string
  authorName?: string
  categoryName?: string
  viewCount?: number
  likeCount?: number
  createdAt?: string
}

interface ArticleResponseWrapper {
  records?: ArticleApiResponse[]
  data?: ArticleApiResponse[]
  content?: ArticleApiResponse[]
}

@Observed
class ArticleItemData {
  id: number
  title: string
  summary: string
  authorName: string
  categoryName: string
  time: string
  content: string
  viewCount: number
  likeCount: number

  constructor(id: number, title: string, summary: string, authorName: string, categoryName: string, time: string,
    content: string, viewCount: number, likeCount: number) {
    this.id = id
    this.title = title
    this.summary = summary
    this.authorName = authorName
    this.categoryName = categoryName
    this.time = time
    this.content = content
    this.viewCount = viewCount
    this.likeCount = likeCount
  }
}

class ArticleDataSource implements IDataSource {
  private dataArray: ArticleItemData[] = []
  private listeners: DataChangeListener[] = []

  totalCount(): number {
    return this.dataArray.length
  }

  getData(index: number): ArticleItemData {
    return this.dataArray[index]
  }

  registerDataChangeListener(listener: DataChangeListener): void {
    if (this.listeners.indexOf(listener) < 0) {
      this.listeners.push(listener)
    }
  }

  unregisterDataChangeListener(listener: DataChangeListener): void {
    const pos = this.listeners.indexOf(listener)
    if (pos >= 0) {
      this.listeners.splice(pos, 1)
    }
  }

  public setData(data: ArticleItemData[]): void {
    this.dataArray = data
    this.listeners.forEach(listener => {
      listener.onDataReloaded()
    })
  }
}

@Component
struct ArticleListItem {
  @Prop item: ArticleItemData
  onItemClick?: (item: ArticleItemData) => void

  build() {
    Column({ space: 6 }) {
      Row() {
        Text(this.item.title)
          .fontSize(17)
          .fontWeight(FontWeight.Medium)
          .fontColor('#222222')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .layoutWeight(1)

        Text(this.item.time)
          .fontSize(12)
          .fontColor('#BBBBBB')
          .margin({ left: 10 })
      }
      .width('100%')

      Text(this.item.summary)
        .fontSize(13)
        .fontColor('#777777')
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')

      Row({ space: 10 }) {
        Text(this.item.categoryName || '未分类')
          .fontSize(12)
          .fontColor('#1890FF')

        Text(this.item.authorName || '匿名')
          .fontSize(12)
          .fontColor('#999999')

        Text(`阅读 ${this.item.viewCount}`)
          .fontSize(12)
          .fontColor('#999999')

        Text(`点赞 ${this.item.likeCount}`)
          .fontSize(12)
          .fontColor('#999999')
      }
      .width('100%')
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 12, bottom: 12 })
    .backgroundColor(Color.White)
    .onClick(() => {
      if (this.onItemClick) {
        this.onItemClick(this.item)
      }
    })
  }
}

@Entry
@Component
struct ArticleList {
  private articleDataSource: ArticleDataSource = new ArticleDataSource()
  @State totalCount: number = 0
  @State selectedArticle: ArticleItemData | null = null
  @State showDetailDialog: boolean = false

  aboutToAppear() {
    this.loadArticles()
  }

  async loadArticles() {
    try {
      const token = await StorageUtil.getToken()
      if (!token) {
        this.loadMockData()
        return
      }

      let httpRequest = http.createHttp()
      try {
        const response = await httpRequest.request(`${API_BASE_URL}/api/articles?pageNum=1&pageSize=100`, {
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
          const parsed = JSON.parse(jsonStr) as ArticleApiResponse[] | ArticleResponseWrapper
          let data: ArticleApiResponse[] = []

          if (Array.isArray(parsed)) {
            data = parsed
          } else if (parsed.records && Array.isArray(parsed.records)) {
            data = parsed.records
          } else if (parsed.data && Array.isArray(parsed.data)) {
            data = parsed.data
          } else if (parsed.content && Array.isArray(parsed.content)) {
            data = parsed.content
          }

          this.setArticleData(data)
        } else {
          this.loadMockData()
        }
      } finally {
        httpRequest.destroy()
      }
    } catch (error) {
      this.loadMockData()
    }
  }

  private setArticleData(data: ArticleApiResponse[]) {
    const listItems = data.map((item: ArticleApiResponse) => this.convertArticle(item))
    this.articleDataSource.setData(listItems)
    this.totalCount = listItems.length
  }

  private convertArticle(item: ArticleApiResponse): ArticleItemData {
    const date = item.createdAt ? new Date(item.createdAt) : new Date()
    const timeStr = `${date.getMonth() + 1}/${date.getDate()}`
    return new ArticleItemData(
      item.id ?? 0,
      item.title ?? '未命名文章',
      item.summary ?? item.content ?? '',
      item.authorName ?? '',
      item.categoryName ?? '',
      timeStr,
      item.content ?? item.summary ?? '',
      item.viewCount ?? 0,
      item.likeCount ?? 0
    )
  }

  loadMockData() {
    const mockData: ArticleItemData[] = []
    for (let i = 0; i < 10; i++) {
      mockData.push(new ArticleItemData(
        i,
        `文章标题 ${i + 1}`,
        `这是第 ${i + 1} 篇文章摘要，用于后端无法访问时演示文章列表。`,
        '系统作者',
        '默认分类',
        `${Math.floor(Math.random() * 12) + 1}/${Math.floor(Math.random() * 28) + 1}`,
        `这是第 ${i + 1} 篇文章的详细内容。\n\n登录后正常情况下这里显示后端数据库中的文章详情。`,
        100 + i,
        10 + i
      ))
    }
    this.articleDataSource.setData(mockData)
    this.totalCount = mockData.length
  }

  private async handleArticleClick(item: ArticleItemData) {
    this.selectedArticle = item
    this.showDetailDialog = true
    await this.loadArticleDetail(item.id)
  }

  private async loadArticleDetail(id: number) {
    const token = await StorageUtil.getToken()
    if (!token || id <= 0 || !this.selectedArticle) {
      return
    }

    let httpRequest = http.createHttp()
    try {
      const response = await httpRequest.request(`${API_BASE_URL}/api/articles/${id}`, {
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
        this.selectedArticle = this.convertArticle(JSON.parse(jsonStr) as ArticleApiResponse)
      }
    } catch (error) {
    } finally {
      httpRequest.destroy()
    }
  }

  build() {
    Stack() {
      Column() {
        Row() {
          Text('文章列表')
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#333333')

          Blank()

          Text(`共 ${this.totalCount} 篇`)
            .fontSize(14)
            .fontColor('#999999')
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 12, bottom: 12 })
        .backgroundColor(Color.White)

        Divider()

        List({ space: 1 }) {
          LazyForEach(
            this.articleDataSource,
            (item: ArticleItemData, index: number) => {
              ListItem() {
                ArticleListItem({
                  item: item,
                  onItemClick: (item: ArticleItemData) => {
                    this.handleArticleClick(item)
                  }
                })
              }
            },
            (item: ArticleItemData, index: number) => `article-${item.id}`
          )
        }
        .width('100%')
        .layoutWeight(1)
        .backgroundColor('#F5F5F5')
        .divider({
          strokeWidth: 1,
          color: '#EEEEEE',
          startMargin: 16,
          endMargin: 16
        })
        .scrollBar(BarState.Auto)
        .edgeEffect(EdgeEffect.Spring)

        Row() {
          Text('点击文章查看详情')
            .fontSize(12)
            .fontColor('#999999')
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
        .padding({ top: 10, bottom: 10 })
        .backgroundColor(Color.White)
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F5F5')

      if (this.showDetailDialog && this.selectedArticle) {
        this.detailDialog()
      }
    }
  }

  @Builder
  detailDialog() {
    Stack() {
      Column()
        .width('100%')
        .height('100%')
        .backgroundColor('rgba(0, 0, 0, 0.5)')
        .onClick(() => {
          this.showDetailDialog = false
        })

      Column() {
        Text(this.selectedArticle!.title)
          .fontSize(19)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')
          .width('100%')
          .padding({ left: 20, right: 20, top: 20 })

        Row({ space: 10 }) {
          Text(this.selectedArticle!.authorName || '匿名')
            .fontSize(12)
            .fontColor('#999999')

          Text(this.selectedArticle!.time)
            .fontSize(12)
            .fontColor('#999999')

          Text(`阅读 ${this.selectedArticle!.viewCount}`)
            .fontSize(12)
            .fontColor('#999999')
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 8, bottom: 12 })

        Divider()
          .color('#F0F0F0')

        Scroll() {
          Column() {
            Text(this.selectedArticle!.content || '暂无正文')
              .fontSize(15)
              .fontColor('#666666')
              .lineHeight(24)
              .padding({ left: 20, right: 20, top: 16, bottom: 16 })
          }
        }
        .layoutWeight(1)

        Button('关闭')
          .width('90%')
          .height(48)
          .fontSize(16)
          .fontColor(Color.White)
          .backgroundColor('#1890FF')
          .borderRadius(24)
          .margin({ bottom: 20 })
          .onClick(() => {
            this.showDetailDialog = false
          })
      }
      .width('86%')
      .height('66%')
      .backgroundColor(Color.White)
      .borderRadius(16)
    }
    .width('100%')
    .height('100%')
    .alignContent(Alignment.Center)
  }
}
