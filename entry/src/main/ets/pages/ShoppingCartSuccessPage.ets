import router from '@ohos.router';

// 购物袋商品接口
interface CartItem {
  id: number
  name: string
  description: string
  englishName: string
  price: number
  quantity: number
  image: string
  selected: boolean
  isSwipeOpen?: boolean
}

@Entry
@Component
struct ShoppingCartSuccessPage {
  // 商品列表数据
  @State cartItems: CartItem[] = [
    {
      id: 1,
      name: '满杯百香果',
      description: '冰/标准',
      englishName: 'Passion Fruit & Coconut Jelly Jasmine Tea',
      price: 17.00,
      quantity: 1,
      image: 'app.media.passion_fruit_cola',
      selected: false,
      isSwipeOpen: false
    },
    {
      id: 2,
      name: '黑糖拿铁',
      description: '冷/半糖/无奶油',
      englishName: 'Brown Sugar Latte',
      price: 28.00,
      quantity: 1,
      image: 'app.media.pink',
      selected: false,
      isSwipeOpen: false
    },
    {
      id: 3,
      name: '奥瑞白',
      description: '热/单份糖',
      englishName: 'Flat White',
      price: 28.00,
      quantity: 3,
      image: 'app.media.flat_white',
      selected: false,
      isSwipeOpen: false
    },
    {
      id: 4,
      name: '椰子冰',
      description: '冰/无奶油',
      englishName: 'Coconut ice',
      price: 20.00,
      quantity: 3,
      image: 'app.media.coconut_ice',
      selected: false,
      isSwipeOpen: false
    }
  ]

  @State isAllSelected: boolean = false
  @State totalPrice: number = 0
  @State activeNavIndex: number = 2

  aboutToAppear(): void {
    this.calculateTotalPrice()
    this.updateAllSelectedStatus()
  }

  calculateTotalPrice(): void {
    this.totalPrice = this.cartItems.reduce((sum: number, item: CartItem) => {
      return item.selected ? sum + (item.price * item.quantity) : sum;
    }, 0);
  }

  build() {
    Column() {
      this.TopBar()
      this.BrandPromotion()
      this.CartList()
      this.BottomActions()
      this.BottomNavigation()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }

  @Builder
  TopBar() {
    Row() {
      Row() {
        Text('<返回')
          .fontSize(16)
          .fontColor('#333333')
      }
      .onClick(() => {
        router.back()
      })

      Text('购物袋')
        .fontSize(18)
        .fontColor('#333333')
        .fontWeight(FontWeight.Bold)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)

      Text('编辑')
        .fontSize(16)
        .fontColor('#666666')
        .onClick(() => {
          this.handleComplete()
        })
    }
    .width('100%')
    .padding({ left: 16, right: 16 })
    .height(56)
    .backgroundColor('#FFFFFF')
    .border({ width: 1, color: '#F0F0F0' })
  }

  @Builder
  BrandPromotion() {
    Row() {
      Column() {
        Text('luckin coffee的新鲜')
          .fontSize(18)
          .fontColor('#333333')
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: 8 })

        Text('喝下第一口，你就会懂')
          .fontSize(14)
          .fontColor('#666666')
      }
      .layoutWeight(1)

      Image($r('app.media.shopbag_bg'))
        .width('100%')
        .height(60)
        .objectFit(ImageFit.Cover)
        .borderRadius(8)
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 16, bottom: 16 })
    .backgroundColor('#FFFFFF')
    .border({ width: 1, color: '#F0F0F0' })
  }

  @Builder
  CartList() {
    Scroll() {
      Column() {
        ForEach(this.cartItems, (item: CartItem, index: number) => {
          this.SwipeCartItem(item, index)
        })
      }
      .width('100%')
    }
    .layoutWeight(1)
  }

  @Builder
  SwipeCartItem(item: CartItem, index: number) {
    Swiper() {
      Column() {
        Row() {
          Column() {
            Image(item.selected ? $r('app.media.yes') : $r('app.media.no'))
              .width(20)
              .height(20)
          }
          .margin({ right: 12 })
          .onClick(() => {
            this.toggleItemSelection(index)
          })

          Image($r(item.image))
            .width(80)
            .height(80)
            .objectFit(ImageFit.Cover)
            .borderRadius(8)
            .margin({ right: 12 })

          Column() {
            Text(item.name)
              .fontSize(16)
              .fontColor('#333333')
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 4 })

            Text(item.description)
              .fontSize(12)
              .fontColor('#666666')
              .margin({ bottom: 4 })

            Text(item.englishName)
              .fontSize(12)
              .fontColor('#999999')
              .margin({ bottom: 8 })
              .maxLines(1)
              .textOverflow({ overflow: TextOverflow.Ellipsis })

            Text(`￥${item.price.toFixed(2)}`)
              .fontSize(16)
              .fontColor('#FF6B6B')
              .fontWeight(FontWeight.Bold)
          }
          .layoutWeight(1)

          Row() {
            Column() {
              Text('-')
                .fontSize(20)
                .fontColor('#333333')
            }
            .width(32)
            .height(32)
            .backgroundColor('#F5F5F5')
            .borderRadius(16)
            .justifyContent(FlexAlign.Center)
            .alignItems(HorizontalAlign.Center)
            .onClick(() => {
              this.decreaseQuantity(index)
            })

            Text(item.quantity.toString())
              .fontSize(16)
              .fontColor('#333333')
              .fontWeight(FontWeight.Medium)
              .width(40)
              .textAlign(TextAlign.Center)

            Column() {
              Text('+')
                .fontSize(20)
                .fontColor('#FFFFFF')
            }
            .width(32)
            .height(32)
            .backgroundColor('#FF6B6B')
            .borderRadius(16)
            .justifyContent(FlexAlign.Center)
            .alignItems(HorizontalAlign.Center)
            .onClick(() => {
              this.increaseQuantity(index)
            })
          }
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 12, bottom: 12 })
        .backgroundColor('#FFFFFF')
      }
      .width('100%')

      Column() {
        Text('删除')
          .fontSize(16)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Medium)
      }
      .width(80)
      .height(80)
      .backgroundColor('#FF6B6B')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .onClick(() => {
        this.deleteSingleItem(index)
      })
    }
    .vertical(false)
    .index(0)
    .autoPlay(false)
    .indicator(false)
    .loop(false)
    .duration(300)
    .itemSpace(0)
    .onChange((currentIndex: number) => {
      this.cartItems[index].isSwipeOpen = (currentIndex === 1)
    })
  }

  @Builder
  BottomActions() {
    Row() {
      Row() {
        Image(this.isAllSelected ? $r('app.media.yes') : $r('app.media.no'))
          .width(20)
          .height(20)

        Text('全选')
          .fontSize(16)
          .fontColor('#333333')
          .margin({ left: 8 })
      }
      .onClick(() => {
        this.toggleAllSelection()
      })

      Text(`合计: ¥${this.totalPrice.toFixed(2)}`)
        .fontSize(16)
        .fontColor('#333333')
        .fontWeight(FontWeight.Bold)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
        .margin({ right: 12 })

      Column() {
        Text('提交订单')
          .fontSize(16)
          .fontColor('#FFFFFF')
      }
      .width(100)
      .height(40)
      .backgroundColor('#FF6B6B')
      .borderRadius(20)
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .margin({ left: 12 })
      .onClick(() => {
        this.handleSubmitOrder()
      })
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 12, bottom: 12 })
    .backgroundColor('#FFFFFF')
    .border({ width: 1, color: '#F0F0F0' })
  }

  @Builder
  BottomNavigation() {
    Row() {
      this.NavItem('首页', 0, 'home', 'home_active')
      this.NavItem('菜单', 1, 'menu', 'menu_active')
      this.NavItem('购物袋', 2, 'shopbag', 'shopbag_active')
      this.NavItem('我的', 3, 'my', 'my_active')
    }
    .width('100%')
    .height(60)
    .backgroundColor('#FFFFFF')
    .border({ width: 1, color: '#F0F0F0' })
    .justifyContent(FlexAlign.SpaceAround)
  }

  @Builder
  NavItem(text: string, index: number, icon: string, activeIcon: string) {
    Column() {
      if (this.activeNavIndex === index) {
        Image($r('app.media.' + activeIcon))
          .width(24)
          .height(24)
          .fillColor('#FF6B6B')
      } else {
        Image($r('app.media.' + icon))
          .width(24)
          .height(24)
          .fillColor('#666666')
      }

      Text(text)
        .fontSize(10)
        .fontColor(this.activeNavIndex === index ? '#FF6B6B' : '#666666')
        .margin({ top: 8 })
    }
    .padding({ top: 8, bottom: 10 })
    .onClick(() => {
      this.activeNavIndex = index
      if (index === 0) {
        router.pushUrl({ url: 'pages/Index' })
      } else if (index === 1) {
        router.pushUrl({ url: 'pages/MenuPage' })
      } else if (index === 3) {
        router.pushUrl({ url: 'pages/MinePage' })
      }
    })
  }

  toggleItemSelection(index: number) {
    this.cartItems[index].selected = !this.cartItems[index].selected
    this.cartItems = [...this.cartItems]
    this.updateAllSelectedStatus()
    this.calculateTotalPrice()
  }

  toggleAllSelection() {
    this.isAllSelected = !this.isAllSelected
    this.cartItems.forEach((item) => {
      item.selected = this.isAllSelected
    })
    this.cartItems = [...this.cartItems]
    this.calculateTotalPrice()
  }

  updateAllSelectedStatus() {
    this.isAllSelected = this.cartItems.every(item => item.selected)
  }

  increaseQuantity(index: number) {
    this.cartItems[index].quantity++
    this.cartItems = [...this.cartItems]
    this.calculateTotalPrice()
  }

  decreaseQuantity(index: number) {
    if (this.cartItems[index].quantity > 1) {
      this.cartItems[index].quantity--
      this.cartItems = [...this.cartItems]
      this.calculateTotalPrice()
    }
  }

  deleteSingleItem(index: number) {
    this.cartItems.splice(index, 1)
    this.cartItems = [...this.cartItems]
    this.calculateTotalPrice()
    this.updateAllSelectedStatus()
  }

  handleComplete() {
    console.log('完成购物袋操作')
    const selectedItems = this.cartItems.filter(item => item.selected)
    console.log('选中的商品:', selectedItems)
    router.back()
  }

  handleSubmitOrder() {
    if (this.totalPrice <= 0) {
      console.log('请选择商品后提交')
      return
    }

    const selectedItems = this.cartItems.filter(item => item.selected)
    if (selectedItems.length === 0) {
      console.log('请选择商品后提交')
      return
    }

    const totalItems = selectedItems.reduce((sum, item) => sum + item.quantity, 0)

    console.log(`提交订单，总价: ¥${this.totalPrice.toFixed(2)}`)

    try {
      router.pushUrl({
        url: 'pages/OrderSettlementPage',
        params: {
          selectedItems: JSON.stringify(selectedItems),
          totalPrice: this.totalPrice,
          totalItems: totalItems
        }
      })
    } catch (error) {
      console.error('跳转失败:', error)
    }
  }
}