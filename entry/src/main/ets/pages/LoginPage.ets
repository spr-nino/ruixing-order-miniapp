import router from '@ohos.router';
import promptAction from '@ohos.promptAction';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

@Entry
@Component
struct LoginPage {
  @State phone: string = ''
  @State code: string = ''
  @State agreed: boolean = true
  @State sentCode: boolean = false

  build() {
    Column() {
      this.TopBar()

      Scroll() {
        Column() {
          this.BrandHeader()
          this.LoginForm()
        }
        .width('100%')
        .padding({ left: 24, right: 24, bottom: 30 })
      }
      .layoutWeight(1)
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
        .height(48)
        .onClick(() => {
          router.back()
        })
      Blank()
    }
    .width('100%')
    .height(56)
    .padding({ left: 12, right: 12 })
    .backgroundColor('#FFFFFF')
  }

  @Builder
  BrandHeader() {
    Column() {
      Image($r('app.media.luckin_raw_coconut_latte'))
        .width(112)
        .height(112)
        .objectFit(ImageFit.Cover)
        .borderRadius(56)
        .margin({ top: 28, bottom: 18 })

      Text('欢迎登录瑞幸点单')
        .fontSize(24)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)

      Text('登录后可查看购物袋、订单和收藏')
        .fontSize(14)
        .fontColor(TEXT_SECONDARY)
        .margin({ top: 8, bottom: 28 })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  LoginForm() {
    Column() {
      Text('手机号')
        .fontSize(14)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Medium)
        .alignSelf(ItemAlign.Start)
        .margin({ bottom: 8 })

      TextInput({ placeholder: '请输入 11 位手机号', text: this.phone })
        .type(InputType.PhoneNumber)
        .fontSize(16)
        .fontColor(TEXT_PRIMARY)
        .placeholderColor('#98A2B3')
        .height(48)
        .padding({ left: 14, right: 14 })
        .backgroundColor('#FFFFFF')
        .borderRadius(8)
        .onChange((value: string) => {
          this.phone = value
        })

      Text('验证码')
        .fontSize(14)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Medium)
        .alignSelf(ItemAlign.Start)
        .margin({ top: 18, bottom: 8 })

      Row() {
        TextInput({ placeholder: '请输入验证码', text: this.code })
          .type(InputType.Number)
          .fontSize(16)
          .fontColor(TEXT_PRIMARY)
          .placeholderColor('#98A2B3')
          .height(48)
          .layoutWeight(1)
          .padding({ left: 14, right: 14 })
          .backgroundColor('#FFFFFF')
          .borderRadius(8)
          .onChange((value: string) => {
            this.code = value
          })

        Button(this.sentCode ? '已发送' : '获取验证码', { type: ButtonType.Capsule })
          .width(104)
          .height(42)
          .fontSize(13)
          .fontColor('#FFFFFF')
          .backgroundColor(LUCKIN_BLUE)
          .margin({ left: 10 })
          .onClick(() => {
            this.sendCode()
          })
      }
      .width('100%')

      Row() {
        Checkbox()
          .select(this.agreed)
          .selectedColor(LUCKIN_BLUE)
          .onChange((value: boolean) => {
            this.agreed = value
          })
        Text('我已阅读并同意用户协议和隐私政策')
          .fontSize(12)
          .fontColor(TEXT_SECONDARY)
          .margin({ left: 6 })
      }
      .width('100%')
      .margin({ top: 18, bottom: 24 })

      Button('登录', { type: ButtonType.Capsule })
        .width('100%')
        .height(48)
        .fontSize(17)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)
        .backgroundColor(LUCKIN_BLUE)
        .onClick(() => {
          this.login()
        })

      Button('暂不登录，先去点单', { type: ButtonType.Normal })
        .width('100%')
        .height(44)
        .fontSize(14)
        .fontColor(LUCKIN_BLUE)
        .backgroundColor('transparent')
        .margin({ top: 12 })
        .onClick(() => {
          router.replaceUrl({ url: 'pages/MenuPage' })
        })
    }
    .width('100%')
  }

  sendCode() {
    if (this.phone.length !== 11) {
      promptAction.showToast({ message: '请输入正确的 11 位手机号', duration: 1800 })
      return
    }
    this.sentCode = true
    this.code = '123456'
    promptAction.showToast({ message: '验证码已自动填入：123456', duration: 1800 })
  }

  login() {
    if (this.phone.length !== 11) {
      promptAction.showToast({ message: '请输入正确的手机号', duration: 1800 })
      return
    }
    if (this.code.length === 0) {
      promptAction.showToast({ message: '请输入验证码', duration: 1800 })
      return
    }
    if (!this.agreed) {
      promptAction.showToast({ message: '请先同意用户协议', duration: 1800 })
      return
    }
    AppStorage.SetOrCreate('isLoggedIn', true)
    AppStorage.SetOrCreate('loginPhone', this.phone)
    promptAction.showToast({ message: '登录成功', duration: 1200 })
    router.replaceUrl({ url: 'pages/MinePage' })
  }
}
