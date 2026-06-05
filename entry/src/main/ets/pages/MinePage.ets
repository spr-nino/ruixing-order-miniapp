import router from '@ohos.router';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

@Entry
@Component
struct MinePage {
  @State activeNavIndex: number = 3
  @StorageLink('isLoggedIn') isLoggedIn: boolean = false
  @StorageLink('loginPhone') loginPhone: string = ''
  @StorageLink('profileNickname') profileNickname: string = '瑞幸用户'
  @StorageLink('profileIntro') profileIntro: string = '喜欢生椰拿铁和清爽果茶'

  aboutToAppear() {
    AppStorage.SetOrCreate('isLoggedIn', this.isLoggedIn)
    AppStorage.SetOrCreate('loginPhone', this.loginPhone)
    AppStorage.SetOrCreate('profileNickname', this.profileNickname)
    AppStorage.SetOrCreate('profileIntro', this.profileIntro)
  }

  build() {
    Column() {
      Scroll() {
        Column() {
          this.UserHeader()
          this.AccountPanel()
          this.MenuList()
        }
        .width('100%')
        .padding({ bottom: 24 })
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
  UserHeader() {
    Stack() {
      Image($r('app.media.luckin_banner_classic'))
        .width('100%')
        .height(190)
        .objectFit(ImageFit.Cover)
      Column() {}
        .width('100%')
        .height(190)
        .backgroundColor('#003B7A66')
      Row() {
        Image($r('app.media.luckin_raw_coconut_latte'))
          .width(64)
          .height(64)
          .objectFit(ImageFit.Cover)
          .borderRadius(32)
          .border({ width: 2, color: '#FFFFFF' })
          .margin({ right: 14 })
        Column() {
          Text(this.profileNickname)
            .fontSize(20)
            .fontColor('#FFFFFF')
            .fontWeight(FontWeight.Bold)
          Text(this.isLoggedIn ? this.maskPhone(this.loginPhone) : '未登录也可以体验个人中心功能')
            .fontSize(13)
            .fontColor('#FFFFFF')
            .margin({ top: 5 })
          Text(this.profileIntro)
            .fontSize(12)
            .fontColor('#FFFFFF')
            .opacity(0.9)
            .margin({ top: 5 })
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .position({ x: 18, y: 84 })
      .width('92%')
    }
    .width('100%')
    .height(190)
  }

  @Builder
  AccountPanel() {
    Row() {
      Column() {
        Text(this.isLoggedIn ? '账号已登录' : '游客体验模式')
          .fontSize(17)
          .fontColor(TEXT_PRIMARY)
          .fontWeight(FontWeight.Bold)
        Text(this.isLoggedIn ? '可继续管理资料、地址和安全设置' : '登录未完成时，功能入口仍可正常演示')
          .fontSize(12)
          .fontColor(TEXT_SECONDARY)
          .margin({ top: 5 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Button(this.isLoggedIn ? '退出' : '去登录', { type: ButtonType.Capsule })
        .width(82)
        .height(34)
        .fontSize(13)
        .fontColor(this.isLoggedIn ? '#F04438' : '#FFFFFF')
        .backgroundColor(this.isLoggedIn ? '#FEF3F2' : LUCKIN_BLUE)
        .onClick(() => {
          if (this.isLoggedIn) {
            AppStorage.SetOrCreate('isLoggedIn', false)
            AppStorage.SetOrCreate('loginPhone', '')
          } else {
            router.pushUrl({ url: 'pages/LoginPage' })
          }
        })
    }
    .width('100%')
    .padding(16)
    .margin({ left: 16, right: 16, top: 14 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }

  @Builder
  MenuList() {
    Column() {
      this.MenuItem('个人资料', '修改昵称、手机号和简介', 'pages/ProfilePage')
      this.MenuItem('我的订单', '查看历史订单', 'pages/MyOrdersPage')
      this.MenuItem('我的收藏', '常点饮品快捷入口', 'pages/FavoritePage')
      this.MenuItem('地址管理', '新增、编辑和选择常用地址', 'pages/AddressManagePage')
      this.MenuItem('安全中心', '账号安全、隐私和登录保护', 'pages/SecurityCenterPage')
    }
    .width('100%')
    .margin({ left: 16, right: 16, top: 12 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }

  @Builder
  MenuItem(title: string, subtitle: string, url: string) {
    Row() {
      Column() {
        Text(title)
          .fontSize(16)
          .fontColor(TEXT_PRIMARY)
          .fontWeight(FontWeight.Medium)
        Text(subtitle)
          .fontSize(12)
          .fontColor(TEXT_SECONDARY)
          .margin({ top: 4 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
      Text('>')
        .fontSize(20)
        .fontColor('#98A2B3')
    }
    .padding({ left: 16, right: 16, top: 15, bottom: 15 })
    .border({ width: { bottom: 1 }, color: '#F0F2F5' })
    .onClick(() => {
      router.pushUrl({ url: url })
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
      if (index === 0) {
        router.pushUrl({ url: 'pages/Index' })
      } else if (index === 1) {
        router.pushUrl({ url: 'pages/MenuPage' })
      } else if (index === 2) {
        router.pushUrl({ url: 'pages/ShoppingCartPage' })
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
