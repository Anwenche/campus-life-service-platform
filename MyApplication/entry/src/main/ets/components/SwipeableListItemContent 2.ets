// ==================== 数据模型 ====================

/**
 * 列表项数据类
 * 使用 @Observed 装饰器，让 @ObjectLink 能够观察其属性变化
 * 当 title、description 等属性更新时，关联的组件会自动重新渲染
 */
@Observed
class ListItemData {
  id: number;          // 唯一标识
  title: string;       // 消息标题
  description: string; // 消息描述
  time: string;        // 显示时间

  constructor(id: number, title: string, description: string, time: string) {
    this.id = id;
    this.title = title;
    this.description = description;
    this.time = time;
  }
}

// ==================== 懒加载数据源 ====================

/**
 * 实现 IDataSource 接口的自定义数据源
 * 用于 LazyForEach 懒加载渲染，避免一次性创建全部组件
 * 通过 DataChangeListener 通知列表组件数据变化（增、删、改）
 */
class ListDataSource implements IDataSource {
  private dataArray: ListItemData[] = [];          // 实际数据存储数组
  private listeners: DataChangeListener[] = [];    // 数据变化监听器列表

  /**
   * 构造函数：初始化指定数量的模拟数据
   * @param count 生成的消息条数
   */
  constructor(count: number) {
    for (let i = 0; i < count; i++) {
      this.dataArray.push(new ListItemData(
        i,
        `消息标题 ${i + 1}`,
        `这是第 ${i + 1} 条消息的详细描述内容`,
        // 生成随机时间字符串，例如 "3:15"
        `${Math.floor(Math.random() * 12) + 1}:${String(Math.floor(Math.random() * 60)).padStart(2, '0')}`
      ));
    }
  }

  // 获取数据总量，供 LazyForEach 确定列表长度
  totalCount(): number {
    return this.dataArray.length;
  }

  // 根据索引获取数据项，供 LazyForEach 渲染每一项
  getData(index: number): ListItemData {
    return this.dataArray[index];
  }

  /**
   * 注册数据变化监听器
   * LazyForEach 初始化时会调用此方法，将内部的监听器传入
   * 当数据发生变化时，必须通过该监听器通知框架刷新
   */
  registerDataChangeListener(listener: DataChangeListener): void {
    if (this.listeners.indexOf(listener) < 0) {
      this.listeners.push(listener);
    }
  }

  /**
   * 注销数据变化监听器
   * 组件销毁时调用，避免内存泄漏
   */
  unregisterDataChangeListener(listener: DataChangeListener): void {
    const pos = this.listeners.indexOf(listener);
    if (pos >= 0) {
      this.listeners.splice(pos, 1);
    }
  }

  /**
   * 删除指定索引的数据项
   * 1. 从 dataArray 中移除
   * 2. 通知所有监听器数据已删除，触发 UI 刷新
   */
  public deleteItem(index: number): void {
    this.dataArray.splice(index, 1);
    this.listeners.forEach(listener => {
      listener.onDataDelete(index); // 通知框架删除项，列表动画更新
    });
  }

  /**
   * 在头部添加一条新数据
   * 1. 插入到数组头部
   * 2. 通知监听器在位置0添加了数据，列表自动滚动/动画
   */
  public addItem(item: ListItemData): void {
    this.dataArray.unshift(item);
    this.listeners.forEach(listener => {
      listener.onDataAdd(0); // 通知框架在索引0处添加了数据
    });
  }
}

// ==================== 列表项组件（支持左滑删除）====================

/**
 * 可左滑操作的列表项组件
 * 通过 onDelete 回调通知父组件删除自身
 * @ObjectLink 绑定被 @Observed 修饰的 ListItemData，属性变化时局部刷新
 */
@Component
struct SwipeableListItem {
  @ObjectLink item: ListItemData;                 // 数据项，双向绑定
  onDelete?: (id: number) => void;                // 删除回调，传递待删除项的 id

  build() {
    Row() {
      // 左侧内容区域（显示标题、描述、时间）
      Row() {
        Column() {
          // 标题，单行显示，超出省略号
          Text(this.item.title)
            .fontSize(18)
            .fontWeight(FontWeight.Medium)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })

          // 描述，单行显示，灰色文字
          Text(this.item.description)
            .fontSize(14)
            .fontColor('#999999')
            .margin({ top: 4 })
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1) // 占据剩余空间，将时间推到右侧

        // 时间，浅灰色，较小字号
        Text(this.item.time)
          .fontSize(12)
          .fontColor('#CCCCCC')
          .margin({ left: 10 })
      }
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })
      .backgroundColor('#FFFFFF')
      .layoutWeight(1) // 在 Row 中占据主要宽度

      // 右侧删除按钮（作为左滑完全展开后的可见区域）
      Button('删除')
        .width(80)
        .height('100%')  // 与左侧内容等高
        .backgroundColor('#FF4444')
        .fontColor('#FFFFFF')
        .fontSize(14)
        .borderRadius(0)
        .onClick(() => {
          if (this.onDelete) {
            this.onDelete(this.item.id); // 触发父组件的删除逻辑
          }
        })
    }
    .width('100%')
    .height(80)
  }
}

// ==================== 主页面 ====================

@Component
export struct SwipeableListItemContent {
  // 懒加载数据源，初始化1000条模拟数据
  private lazyDataSource: ListDataSource = new ListDataSource(1000);
  @State totalCount: number = 0;  // 新增：用状态驱动总数显示

  aboutToAppear() {
    this.totalCount = this.lazyDataSource.totalCount(); // 初始同步
  }

  /**
   * 处理删除操作
   * 遍历数据源找到对应 id 的项，通过数据源方法删除并通知 UI
   * @param id 待删除项的 id
   */
  private handleDelete(id: number): void {
    for (let i = 0; i < this.lazyDataSource.totalCount(); i++) {
      if (this.lazyDataSource.getData(i).id === id) {
        this.lazyDataSource.deleteItem(i); // 调用数据源删除方法，自动触发列表更新
        this.totalCount = this.lazyDataSource.totalCount(); // 关键：手动刷新状态
        break;
      }
    }
  }

  build() {
    Column() {
      // ---------- 顶部标题栏 ----------
      Row() {
        Text('消息列表')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')

        Blank() // 弹性空白，将总数文本推到右侧

        Text(`共 ${this.totalCount} 条`)
          .fontSize(14)
          .fontColor('#999999')
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })
      .backgroundColor('#FFFFFF')

      Divider() // 标题栏与列表之间的分割线

      // ---------- 懒加载列表 ----------
      // 使用 List 组件配合 LazyForEach 实现高性能长列表
      List({ space: 1 }) { // 项间距1像素，用于显示分割线效果
        LazyForEach(
          this.lazyDataSource, // 数据源
          (item: ListItemData, index: number) => {
            ListItem() {
              // 将数据项传递给 SwipeableListItem，并绑定删除回调
              SwipeableListItem({
                item: item,
                onDelete: (id: number) => {
                  this.handleDelete(id);
                }
              })
            }
            // 使用 swipeAction 设置列表项右滑（end）时显示的删除按钮
            .swipeAction({ end: this.deleteButton(item) })
          },
          // 唯一键生成函数，帮助框架追踪每项，提高 diff 效率
          (item: ListItemData, index: number) => `item-${item.id}`
        )
      }
      .width('100%')
      .layoutWeight(1) // 占据剩余高度
      .backgroundColor('#F5F5F5')
      // 列表项之间内嵌分割线样式
      .divider({
        strokeWidth: 1,
        color: '#EEEEEE',
        startMargin: 16,
        endMargin: 16
      })
      // 滚动条相关属性
      .scrollBar(BarState.Auto)    // 自动显示/隐藏滚动条
      .scrollBarColor('#CCCCCC')   // 滚动条颜色
      .scrollBarWidth(4)           // 滚动条宽度
      .edgeEffect(EdgeEffect.Spring) // 边缘回弹效果

      // ---------- 底部提示栏 ----------
      Row() {
        Text('左滑可删除消息')
          .fontSize(12)
          .fontColor('#999999')
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
      .padding({ top: 10, bottom: 10 })
      .backgroundColor('#FFFFFF')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  /**
   * 使用 @Builder 构建右滑删除按钮
   * 该构建器生成按钮样式，在 swipeAction 中复用
   * 点击删除按钮同样调用 handleDelete 执行删除
   */
  @Builder
  deleteButton(item: ListItemData) {
    Button('删除')
      .width(80)
      .height('100%')
      .backgroundColor('#FF4444')
      .fontColor('#FFFFFF')
      .fontSize(14)
      .borderRadius(0)
      .onClick(() => {
        this.handleDelete(item.id); // 执行删除逻辑
      })
  }
}
