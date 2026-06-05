import router from '@ohos.router';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

@Entry
@Component
struct ShoppingCartPage {
  @State activeNavIndex: number = 2
  @StorageLink('isLoggedIn') isLoggedIn: boolean = false
  @StorageLink('loginPhone') loginPhone: string = ''

  aboutToAppear() {
    AppStorage.SetOrCreate('isLoggedIn', this.isLoggedIn)
    AppStorage.SetOrCreate('loginPhone', this.loginPhone)
  }

  build() {
    Column() {
      this.TopBar()
      if (this.isLoggedIn) {
        this.CartHeader()
        this.EmptyCart()
      } else {
        this.LoginRequired()
      }
      this.BottomNavigation()
    }
    .width('100%')
    .height('100%')
    .backgroundColor(PAGE_BG)
  }

  @Builder
  TopBar() {
    Row() {
      Text('‹')
        .fontSize(30)
        .fontColor(TEXT_PRIMARY)
        .width(36)
        .height(44)
        .onClick(() => {
          router.back()
        })

      Text('购物袋')
        .fontSize(18)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)

      Blank().width(36)
    }
    .width('100%')
    .height(56)
    .padding({ left: 12, right: 12 })
    .backgroundColor('#FFFFFF')
  }

  @Builder
  LoginRequired() {
    Column() {
      Row() {
        Column() {
          Text('登录后查看购物袋')
            .fontSize(18)
            .fontColor(TEXT_PRIMARY)
            .fontWeight(FontWeight.Bold)
          Text('订单、优惠券和购物袋会同步展示')
            .fontSize(13)
            .fontColor(TEXT_SECONDARY)
            .margin({ top: 6 })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)
        Button('去登录', { type: ButtonType.Capsule })
          .width(92)
          .height(36)
          .fontSize(14)
          .fontColor('#FFFFFF')
          .backgroundColor(LUCKIN_BLUE)
          .onClick(() => {
            router.pushUrl({ url: 'pages/LoginPage' })
          })
      }
      .width('100%')
      .padding(18)
      .backgroundColor('#FFFFFF')
      .borderRadius(8)
      .margin({ left: 16, right: 16, top: 16 })

      Blank()
      Image($r('app.media.shopbag_bg'))
        .width(220)
        .height(150)
        .objectFit(ImageFit.Contain)
        .margin({ bottom: 20 })
      Text('请先登录')
        .fontSize(18)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
      Text('登录后即可查看购物袋内容')
        .fontSize(14)
        .fontColor(TEXT_SECONDARY)
        .margin({ top: 8 })
      Blank()
    }
    .layoutWeight(1)
    .width('100%')
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  CartHeader() {
    Row() {
      Column() {
        Text('已登录')
          .fontSize(15)
          .fontColor(TEXT_PRIMARY)
          .fontWeight(FontWeight.Bold)
        Text(this.maskPhone(this.loginPhone))
          .fontSize(12)
          .fontColor(TEXT_SECONDARY)
          .margin({ top: 4 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
      Button('继续点单', { type: ButtonType.Capsule })
        .width(104)
        .height(36)
        .fontSize(14)
        .fontColor('#FFFFFF')
        .backgroundColor(LUCKIN_BLUE)
        .onClick(() => {
          router.pushUrl({ url: 'pages/MenuPage' })
        })
    }
    .width('100%')
    .padding(18)
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
    .margin({ left: 16, right: 16, top: 16 })
  }

  @Builder
  EmptyCart() {
    Column() {
      Image($r('app.media.shopbag_bg'))
        .width(220)
        .height(150)
        .objectFit(ImageFit.Contain)
        .margin({ bottom: 20 })

      Text('购物袋还是空的')
        .fontSize(18)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)

      Text('去菜单里挑一杯喜欢的饮品吧')
        .fontSize(14)
        .fontColor(TEXT_SECONDARY)
        .margin({ top: 8, bottom: 22 })

      Button('去点单', { type: ButtonType.Capsule })
        .width(180)
        .height(44)
        .fontSize(16)
        .fontColor('#FFFFFF')
        .backgroundColor(LUCKIN_BLUE)
        .onClick(() => {
          router.pushUrl({ url: 'pages/MenuPage' })
        })
    }
    .width('100%')
    .layoutWeight(1)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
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
      if (index === 0) {
        router.pushUrl({ url: 'pages/Index' })
      } else if (index === 1) {
        router.pushUrl({ url: 'pages/MenuPage' })
      } else if (index === 3) {
        router.pushUrl({ url: 'pages/MinePage' })
      }
    })
  }

  maskPhone(phone: string): string {
    if (phone.length === 11) {
      return phone.substring(0, 3) + '****' + phone.substring(7)
    }
    return '已登录用户'
  }
}
