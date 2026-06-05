import router from '@ohos.router';
import promptAction from '@ohos.promptAction';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

@Entry
@Component
struct ProfilePage {
  @StorageLink('loginPhone') loginPhone: string = ''
  @StorageLink('profileNickname') profileNickname: string = '瑞幸用户'
  @StorageLink('profileIntro') profileIntro: string = '喜欢生椰拿铁和清爽果茶'

  @State editNickname: string = ''
  @State editPhone: string = ''
  @State editIntro: string = ''
  @State editGender: string = '保密'
  @State editBirthday: string = '2002-06-18'

  aboutToAppear() {
    AppStorage.SetOrCreate('profileNickname', this.profileNickname)
    AppStorage.SetOrCreate('profileIntro', this.profileIntro)
    AppStorage.SetOrCreate('loginPhone', this.loginPhone)
    this.editNickname = this.profileNickname
    this.editPhone = this.loginPhone.length > 0 ? this.loginPhone : '15219209758'
    this.editIntro = this.profileIntro
  }

  build() {
    Column() {
      this.TopBar()
      Scroll() {
        Column() {
          this.AvatarCard()
          this.EditCard()
          this.PreferenceCard()
        }
        .width('100%')
        .padding({ bottom: 28 })
      }
      .layoutWeight(1)
      .width('100%')
      .scrollable(ScrollDirection.Vertical)
      .scrollBar(BarState.Auto)
      .edgeEffect(EdgeEffect.Spring)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(PAGE_BG)
  }

  @Builder
  TopBar() {
    Row() {
      Text('<')
        .fontSize(28)
        .fontColor('#FFFFFF')
        .width(36)
        .onClick(() => router.back())
      Text('修改个人信息')
        .fontSize(18)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
      Text('保存')
        .fontSize(14)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Medium)
        .width(48)
        .textAlign(TextAlign.End)
        .onClick(() => {
          this.saveProfile()
        })
    }
    .height(56)
    .padding({ left: 12, right: 16 })
    .backgroundColor(LUCKIN_BLUE)
  }

  @Builder
  AvatarCard() {
    Column() {
      Image($r('app.media.luckin_raw_coconut_latte'))
        .width(78)
        .height(78)
        .objectFit(ImageFit.Cover)
        .borderRadius(39)
        .margin({ top: 18, bottom: 10 })
      Text('点击可更换头像')
        .fontSize(12)
        .fontColor(LUCKIN_BLUE)
        .margin({ bottom: 18 })
    }
    .width('100%')
    .margin({ left: 16, right: 16, top: 16 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  EditCard() {
    Column() {
      this.InputItem('昵称', '请输入昵称', this.editNickname, 0)
      this.InputItem('手机号', '请输入手机号', this.editPhone, 1)
      this.InputItem('简介', '请输入简介', this.editIntro, 2)
      this.InputItem('生日', '例如 2002-06-18', this.editBirthday, 3)

      Row() {
        this.GenderButton('男')
        this.GenderButton('女')
        this.GenderButton('保密')
      }
      .width('100%')
      .margin({ top: 12 })

      Button('保存修改', { type: ButtonType.Capsule })
        .width('100%')
        .height(46)
        .fontSize(16)
        .fontColor('#FFFFFF')
        .backgroundColor(LUCKIN_BLUE)
        .margin({ top: 22 })
        .onClick(() => {
          this.saveProfile()
        })
    }
    .padding({ left: 16, right: 16, top: 12, bottom: 18 })
    .margin({ left: 16, right: 16, top: 12 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }

  @Builder
  PreferenceCard() {
    Column() {
      Text('常用偏好')
        .fontSize(18)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
        .alignSelf(ItemAlign.Start)
      Text('少冰 / 半糖 / 门店自提')
        .fontSize(14)
        .fontColor(TEXT_SECONDARY)
        .margin({ top: 8 })
        .alignSelf(ItemAlign.Start)
    }
    .padding(16)
    .margin({ left: 16, right: 16, top: 12 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }

  @Builder
  InputItem(label: string, placeholder: string, value: string, type: number) {
    Column() {
      Text(label)
        .fontSize(14)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Medium)
        .alignSelf(ItemAlign.Start)
        .margin({ top: 10, bottom: 8 })
      TextInput({ placeholder: placeholder, text: value })
        .fontSize(15)
        .fontColor(TEXT_PRIMARY)
        .placeholderColor('#98A2B3')
        .height(46)
        .padding({ left: 12, right: 12 })
        .backgroundColor('#F6F8FB')
        .borderRadius(8)
        .type(type === 1 ? InputType.PhoneNumber : InputType.Normal)
        .onChange((text: string) => {
          if (type === 0) {
            this.editNickname = text
          } else if (type === 1) {
            this.editPhone = text
          } else if (type === 2) {
            this.editIntro = text
          } else {
            this.editBirthday = text
          }
        })
    }
    .width('100%')
  }

  @Builder
  GenderButton(value: string) {
    Text(value)
      .layoutWeight(1)
      .height(38)
      .fontSize(14)
      .fontColor(this.editGender === value ? '#FFFFFF' : TEXT_SECONDARY)
      .textAlign(TextAlign.Center)
      .lineHeight(38)
      .backgroundColor(this.editGender === value ? LUCKIN_BLUE : '#F2F4F7')
      .borderRadius(19)
      .margin({ right: value === '保密' ? 0 : 8 })
      .onClick(() => {
        this.editGender = value
      })
  }

  saveProfile() {
    if (this.editNickname.trim().length === 0) {
      promptAction.showToast({ message: '昵称不能为空', duration: 1600 })
      return
    }
    if (this.editPhone.length !== 11) {
      promptAction.showToast({ message: '请输入 11 位手机号', duration: 1600 })
      return
    }
    AppStorage.SetOrCreate('profileNickname', this.editNickname)
    AppStorage.SetOrCreate('profileIntro', this.editIntro)
    AppStorage.SetOrCreate('loginPhone', this.editPhone)
    promptAction.showToast({ message: '个人信息已保存', duration: 1600 })
    router.back()
  }
}
