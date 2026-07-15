// ==================== 整体说明 ====================
// 本示例演示了 ArkUI 组件复用与数据传递方式：
// @Component 自定义组件
// @State 组件内状态
// @Prop  父传子（单向）
// @Link  父子双向同步
// @Observed + @ObjectLink 观察对象属性变化
// 最后实现一个可修改数量的购物车，并实时计算总价
// =================================================

// 1. 简单的问好组件（会被复用三次）
@Component
struct Greeting {
  build() {
    Text('你好，鸿蒙开发者！')
      .fontSize(24)          // 字号
      .fontColor('#333333')  // 文字颜色
  }
}

// 2. 用户卡片组件 - 演示 @Prop 父传子
@Component
struct UserCard {
  @Prop name: string;    // 从父组件接收名字，单向传递
  @Prop avatar: string;  // 头像路径

  build() {
    Row() {
      Text(this.name)             // 显示名字
        .fontSize(18)
        .margin({ left: 10 })
    }
    .padding(10)
    .backgroundColor('#F5F5F5')
    .borderRadius(8)
    .width('100%')
  }
}

// 3. 开关组件 - 演示 @Link 双向同步
@Component
struct ToggleSwitch {
  @Link isOn: boolean;  // 与父组件的状态双向绑定，用 $ 符号传递

  build() {
    Row() {
      Text(this.isOn ? '开' : '关')   // 根据状态显示文字
        .fontSize(16)
      // 系统 Toggle 组件，isOn 与 @Link 变量双向绑定
      Toggle({ type: ToggleType.Switch, isOn: this.isOn })
        .onChange((value: boolean) => {
          this.isOn = value;  // 用户滑动开关时，更新双向绑定的值
        })
    }
    .justifyContent(FlexAlign.SpaceBetween)
    .width('100%')
  }
}

// 4. 数量选择器组件 - 演示 @Prop + 回调函数
@Component
struct QuantitySelector {
  @Prop count: number;                     // 当前数量，父组件传入
  onCountChange?: (newCount: number) => void; // 可选回调，当数量变化时通知父组件
  private min: number = 0;   // 最小值
  private max: number = 99;  // 最大值

  build() {
    Row() {
      Button('-')
        .width(30)
        .onClick(() => {
          // 只有大于最小值才允许减
          if (this.count > this.min) {
            if (this.onCountChange) {
              this.onCountChange(this.count - 1); // 通过回调把新数量传给父组件
            }
          }
        })
      Text(this.count.toString())   // 显示当前数量
        .fontSize(18)
        .margin({ left: 10, right: 10 })
      Button('+')
        .width(30)
        .onClick(() => {
          // 只有小于最大值才允许加
          if (this.count < this.max) {
            if (this.onCountChange) {
              this.onCountChange(this.count + 1);
            }
          }
        })
    }
  }
}

// 5. 购物车条目组件 - 演示 @ObjectLink 观察对象属性变化
@Component
struct CartItem {
  @ObjectLink item: CartItemData;   // 观察整个 CartItemData 对象属性的变化
  onQuantityChange?: () => void;    // 数量变化时的通知回调

  build() {
    Row() {
      Column() {
        Text(this.item.name)       // 商品名
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
        Text(`¥${this.item.price}`) // 单价
          .fontSize(14)
          .fontColor('#999999')
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)   // 占据剩余空间

      // 内嵌数量选择器，并传入当前数量和变化回调
      QuantitySelector({
        count: this.item.quantity,
        onCountChange: (newCount: number) => {
          this.item.quantity = newCount;   // 更新对象的 quantity 属性
          if (this.onQuantityChange) {
            this.onQuantityChange();       // 通知父组件重新计算总价
          }
        }
      })
    }
    .width('100%')
    .padding(12)
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }
}

// 6. 数据模型 - 用 @Observed 装饰，使属性变化可被 @ObjectLink 观察
@Observed
class CartItemData {
  name: string;     // 商品名称
  price: number;    // 单价
  quantity: number; // 数量

  constructor(name: string, price: number, quantity: number) {
    this.name = name;
    this.price = price;
    this.quantity = quantity;
  }
}

// 7. 入口页面 - 组合所有组件，形成完整购物车
@Entry
@Component
struct ComponentReuse {
  // @State 父组件自己的状态
  @State parentName: string = '张三';
  @State darkMode: boolean = false;  // 是否深色模式

  // 购物车数据，用 @Watch 监听变化，一旦变化就调用 onCartChange
  @State @Watch('onCartChange') cartList: CartItemData[] = [
    new CartItemData('鸿蒙手机', 4999, 1),
    new CartItemData('FreeBuds耳机', 999, 2),
    new CartItemData('智能手表', 1299, 0)
  ];

  @State totalPrice: number = 0;  // 总价

  // 页面即将出现时计算一次总价
  aboutToAppear() {
    this.calcTotal();
  }

  // 计算总价的方法
  calcTotal() {
    let sum = 0;
    for (let i = 0; i < this.cartList.length; i++) {
      const item = this.cartList[i];
      sum += item.price * item.quantity;  // 累加 单价*数量
    }
    this.totalPrice = sum;
  }

  // cartList 变化时触发（因为 @Watch），重新计算总价
  onCartChange() {
    this.calcTotal();
  }

  build() {
    Scroll() {  // 页面可能较长，用滚动容器
      Column({ space: 16 }) {
        // ------ 基础示例 - 组件复用 ------
        Text('基础示例')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .alignSelf(ItemAlign.Start)

        // 同一个 Greeting 组件被使用了三次
        Greeting()
        Greeting()
        Greeting()

        Divider().margin({ top: 10, bottom: 10 })

        // ------ @Prop 单向传递演示 ------
        Text('@Prop 单向传递（父传子）')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .alignSelf(ItemAlign.Start)

        // 传递 parentName 给子组件，这里是 '张三'
        UserCard({ name: this.parentName, avatar: 'icon_user1.png' })
        // 也可以直接传固定值
        UserCard({ name: '李四', avatar: 'icon_user2.png' })

        // 点击按钮修改 parentName，观察子组件是否更新
        Button('修改父组件名字')
          .onClick(() => {
            this.parentName = '张三（已改名）';  // 父变子变
          })

        Divider().margin({ top: 10, bottom: 10 })

        // ------ @Link 双向同步演示 ------
        Text('@Link 双向同步')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .alignSelf(ItemAlign.Start)

        // 用 $ 符号传递，建立双向绑定关系
        ToggleSwitch({ isOn: $darkMode })

        // 根据 darkMode 切换显示文字和颜色
        Text(`当前模式：${this.darkMode ? '深色' : '浅色'}`)
          .fontSize(18)
          .fontColor(this.darkMode ? '#FFFFFF' : '#000000')

        Divider().margin({ top: 10, bottom: 10 })

        // ------ 购物车综合案例 ------
        Text('购物车综合案例')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .alignSelf(ItemAlign.Start)

        // 使用 ForEach 循环渲染购物车列表
        // 第三个参数是 key 生成函数，帮助框架识别每项的唯一性
        ForEach(this.cartList,
          (item: CartItemData, index: number) => {
            // 每个 CartItem 接收 cartList 中的一项对象
            // onQuantityChange 回调触发 calcTotal 重新计算总价
            CartItem({
              item: item,
              onQuantityChange: (): void => { this.calcTotal(); }
            })
          },
          (item: CartItemData, index: number) => `${index}-${item.name}`
        )

        // 显示总价
        Row() {
          Text('合计：')
            .fontSize(20)
          Text(`¥${this.totalPrice}`)
            .fontSize(20)
            .fontColor('#FF5500')
            .fontWeight(FontWeight.Bold)
        }
        .width('100%')
        .justifyContent(FlexAlign.End)   // 右对齐
        .margin({ top: 20 })
      }
      .width('100%')
      .padding(20)
    }
    .width('100%')
    .height('100%')
    // 根据深色模式切换背景色
    .backgroundColor(this.darkMode ? '#333333' : '#F0F0F0')
  }
}