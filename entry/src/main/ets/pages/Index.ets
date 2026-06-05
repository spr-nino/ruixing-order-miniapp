import router from '@ohos.router';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

@Entry
@Component
struct Index {
  @State activeNavIndex: number = 0
  @State searchKeyword: string = ''
  @State currentImageIndex: number = 0

  private carouselTimer: number | null = null
  private carouselInterval: number = 3200

  @State bannerImages: string[] = [
    'app.media.luckin_banner_coconut',
    'app.media.luckin_banner_summer',
    'app.media.luckin_banner_classic'
  ]

  @State productList: Product[] = [
    { id: 1, name: '生椰拿铁', englishName: 'Raw Coconut Latte', price: 19.90, tag: '招牌', image: 'app.media.luckin_raw_coconut_latte' },
    { id: 2, name: '轻轻茉莉拿铁', englishName: 'Jasmine Latte', price: 18.90, tag: '新品', image: 'app.media.luckin_light_jasmine_latte' },
    { id: 3, name: '橙C美式', englishName: 'Orange C Americano', price: 17.90, tag: '清爽', image: 'app.media.luckin_orange_c_americano' },
    { id: 4, name: '厚乳拿铁', englishName: 'Thick Milk Latte', price: 18.90, tag: '醇厚', image: 'app.media.luckin_thick_milk_latte' },
    { id: 5, name: '标准美式', englishName: 'Americano', price: 13.90, tag: '经典', image: 'app.media.luckin_americano' },
    { id: 11, name: '椰云瑞纳冰', englishName: 'Coconut Ice', price: 21.90, tag: '冰饮', image: 'app.media.luckin_coconut_ice_hd' },
    { id: 8, name: '抹茶好喝椰', englishName: 'Matcha Coconut Latte', price: 19.90, tag: '生椰', image: 'app.media.luckin_matcha_latte_hd' },
    { id: 10, name: '桃桃乌龙', englishName: 'Peach Oolong', price: 16.90, tag: '果茶', image: 'app.media.luckin_peach_oolong' },
    { id: 12, name: '黑糖波波瑞纳冰', englishName: 'Brown Sugar Boba Ice', price: 20.90, tag: '瑞纳冰', image: 'app.media.luckin_brown_sugar_boba_hd' },
    { id: 13, name: '西柚茉莉', englishName: 'Grapefruit Jasmine', price: 16.90, tag: '果茶', image: 'app.media.luckin_grapefruit_jasmine' },
    { id: 14, name: '芝士厚乳拿铁', englishName: 'Cheese Milk Latte', price: 20.90, tag: '新品', image: 'app.media.luckin_cheese_latte' }
  ]

  aboutToAppear() {
    this.startCarousel()
  }

  aboutToDisappear() {
    this.stopCarousel()
  }

  build() {
    Column() {
      this.TopBar()
      Scroll() {
        Column() {
          this.MainBanner()
          this.QuickActions()
          this.SectionTitle()
          this.ProductGrid()
        }
        .width('100%')
        .padding({ bottom: 30 })
      }
      .layoutWeight(1)
      .width('100%')
      .scrollable(ScrollDirection.Vertical)
      .scrollBar(BarState.Auto)
      .edgeEffect(EdgeEffect.Spring)

      this.BottomNavigation()
    }
    .width('100%')
    .height('100%')
    .backgroundColor(PAGE_BG)
  }

  @Builder
  TopBar() {
    Column() {
      Row() {
        Column() {
          Text('下午好')
            .fontSize(18)
            .fontColor(TEXT_PRIMARY)
            .fontWeight(FontWeight.Bold)
          Text('去下单一杯喜欢的咖啡')
            .fontSize(12)
            .fontColor(TEXT_SECONDARY)
            .margin({ top: 2 })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)

        Text('登录')
          .fontSize(14)
          .fontColor(LUCKIN_BLUE)
          .fontWeight(FontWeight.Medium)
          .onClick(() => {
            router.pushUrl({ url: 'pages/LoginPage' })
          })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 10 })

      Row() {
        Image($r('app.media.search'))
          .width(17)
          .height(17)
          .margin({ left: 14, right: 8 })
          .fillColor(LUCKIN_BLUE)

        TextInput({
          placeholder: '搜索 生椰拿铁 / 美式 / 果茶',
          text: this.searchKeyword
        })
          .placeholderColor('#98A2B3')
          .fontColor(TEXT_PRIMARY)
          .fontSize(14)
          .layoutWeight(1)
          .height(42)
          .backgroundColor('transparent')
          .onChange((value: string) => {
            this.searchKeyword = value
            if (value.trim().length > 0) {
              router.pushUrl({ url: 'pages/CoffeeSearchPage', params: { keyword: value } })
            }
          })
          .onClick(() => {
            router.pushUrl({ url: 'pages/CoffeeSearchPage', params: { keyword: '' } })
          })
      }
      .height(42)
      .margin({ left: 16, right: 16, top: 12, bottom: 12 })
      .backgroundColor('#EEF4FF')
      .borderRadius(21)
    }
    .width('100%')
    .backgroundColor('#FFFFFF')
  }

  @Builder
  MainBanner() {
    Stack() {
      Image($r(this.bannerImages[this.currentImageIndex]))
        .width('100%')
        .height(170)
        .objectFit(ImageFit.Cover)
        .borderRadius(8)

      Text('今日推荐')
        .fontSize(12)
        .fontColor('#FFFFFF')
        .backgroundColor(LUCKIN_BLUE)
        .borderRadius(12)
        .padding({ left: 10, right: 10, top: 5, bottom: 5 })
        .position({ x: 18, y: 18 })

      Row() {
        ForEach(this.bannerImages, (item: string, index: number) => {
          Column() {}
            .width(this.currentImageIndex === index ? 18 : 7)
            .height(7)
            .backgroundColor(this.currentImageIndex === index ? '#FFFFFF' : '#BBD3F2')
            .borderRadius(4)
            .margin({ left: index === 0 ? 0 : 6 })
        })
      }
      .position({ x: 0, y: 146 })
      .width('100%')
      .justifyContent(FlexAlign.Center)
    }
    .width('100%')
    .height(190)
    .padding({ left: 16, right: 16, top: 14 })
  }

  @Builder
  QuickActions() {
    Row() {
      this.ActionItem('现在下单', '自提 / 外送', 0)
      this.ActionItem('优惠券', '查看可用券', 1)
      this.ActionItem('我的订单', '继续购买', 2)
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 4 })
  }

  @Builder
  ActionItem(title: string, subtitle: string, index: number) {
    Column() {
      Text(title)
        .fontSize(14)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
      Text(subtitle)
        .fontSize(11)
        .fontColor(TEXT_SECONDARY)
        .margin({ top: 4 })
    }
    .layoutWeight(1)
    .height(66)
    .alignItems(HorizontalAlign.Start)
    .justifyContent(FlexAlign.Center)
    .padding({ left: 12 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
    .margin({ right: index === 2 ? 0 : 8 })
    .onClick(() => {
      if (index === 0) {
        router.pushUrl({ url: 'pages/MenuPage' })
      } else if (index === 2) {
        router.pushUrl({ url: 'pages/MyOrdersPage' })
      }
    })
  }

  @Builder
  SectionTitle() {
    Row() {
      Column() {
        Text('推荐饮品')
          .fontSize(18)
          .fontColor(TEXT_PRIMARY)
          .fontWeight(FontWeight.Bold)
        Text('上下滚动查看更多饮品')
          .fontSize(11)
          .fontColor('#98A2B3')
          .margin({ top: 4 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Text('更多')
        .fontSize(14)
        .fontColor(LUCKIN_BLUE)
        .onClick(() => {
          router.pushUrl({ url: 'pages/MenuPage' })
        })
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 18, bottom: 10 })
  }

  @Builder
  ProductGrid() {
    Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceBetween }) {
      ForEach(this.productList, (product: Product) => {
        this.ProductItem(product)
      })
    }
    .width('100%')
    .padding({ left: 16, right: 16 })
  }

  @Builder
  ProductItem(product: Product) {
    Column() {
      Stack() {
        Image($r(product.image))
          .width('100%')
          .height(138)
          .objectFit(ImageFit.Cover)
          .borderRadius(8)

        Text(product.tag)
          .fontSize(10)
          .fontColor('#FFFFFF')
          .backgroundColor(LUCKIN_BLUE)
          .borderRadius(4)
          .padding({ left: 6, right: 6, top: 3, bottom: 3 })
          .position({ x: 8, y: 8 })
      }
      .width('100%')
      .height(138)

      Column() {
        Text(product.name)
          .fontSize(15)
          .fontColor(TEXT_PRIMARY)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 8 })
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Text(product.englishName)
          .fontSize(10)
          .fontColor(TEXT_SECONDARY)
          .margin({ top: 3, bottom: 8 })
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Row() {
          Text(`¥${product.price.toFixed(2)}`)
            .fontSize(16)
            .fontColor(LUCKIN_BLUE)
            .fontWeight(FontWeight.Bold)
          Blank()
          Text('+')
            .fontSize(20)
            .fontColor('#FFFFFF')
            .fontWeight(FontWeight.Bold)
            .width(28)
            .height(28)
            .textAlign(TextAlign.Center)
            .lineHeight(28)
            .backgroundColor(LUCKIN_BLUE)
            .borderRadius(14)
        }
        .width('100%')
      }
      .padding({ left: 8, right: 8, bottom: 8 })
    }
    .width('48%')
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
    .margin({ bottom: 12 })
    .onClick(() => {
      router.pushUrl({ url: 'pages/ProductDetailPage', params: { productId: product.id } })
    })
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
    .height(62)
    .backgroundColor('#FFFFFF')
    .border({ width: { top: 1 }, color: '#E5E7EB' })
    .justifyContent(FlexAlign.SpaceAround)
  }

  @Builder
  NavItem(text: string, index: number, icon: string, activeIcon: string) {
    Column() {
      Image($r('app.media.' + (this.activeNavIndex === index ? activeIcon : icon)))
        .width(24)
        .height(24)
        .fillColor(this.activeNavIndex === index ? LUCKIN_BLUE : '#98A2B3')

      Text(text)
        .fontSize(10)
        .fontColor(this.activeNavIndex === index ? LUCKIN_BLUE : '#98A2B3')
        .margin({ top: 5 })
    }
    .padding({ top: 8, bottom: 8 })
    .onClick(() => {
      this.activeNavIndex = index
      if (index === 1) {
        router.pushUrl({ url: 'pages/MenuPage' })
      } else if (index === 2) {
        router.pushUrl({ url: 'pages/ShoppingCartPage' })
      } else if (index === 3) {
        router.pushUrl({ url: 'pages/MinePage' })
      }
    })
  }

  startCarousel() {
    if (this.carouselTimer) {
      clearInterval(this.carouselTimer)
    }
    this.carouselTimer = setInterval(() => {
      this.currentImageIndex = (this.currentImageIndex + 1) % this.bannerImages.length
    }, this.carouselInterval)
  }

  stopCarousel() {
    if (this.carouselTimer) {
      clearInterval(this.carouselTimer)
      this.carouselTimer = null
    }
  }
}

interface Product {
  id: number
  name: string
  englishName: string
  price: number
  tag: string
  image: string
}
