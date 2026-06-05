import router from '@ohos.router';
import promptAction from '@ohos.promptAction';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

@Entry
@Component
struct SecurityCenterPage {
  @StorageLink('loginPhone') loginPhone: string = ''
  @StorageLink('isLoggedIn') isLoggedIn: boolean = false
  @State smsProtect: boolean = true
  @State privacyProtect: boolean = true
  @State payProtect: boolean = false
  @State deviceProtect: boolean = true

  build() {
    Column() {
      this.TopBar()
      Scroll() {
        Column() {
          this.AccountCard()
          this.SecurityOptions()
          this.DeviceCard()
          this.ActionPanel()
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
      Text('安全中心')
        .fontSize(18)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
      Blank().width(36)
    }
    .height(56)
    .padding({ left: 12, right: 12 })
    .backgroundColor(LUCKIN_BLUE)
  }

  @Builder
  AccountCard() {
    Column() {
      Text('账号安全状态')
        .fontSize(18)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
        .alignSelf(ItemAlign.Start)
      Text(this.isLoggedIn ? '当前账号已登录，建议保持安全保护开启。' : '当前为游客体验模式，仍可演示安全设置。')
        .fontSize(13)
        .fontColor(TEXT_SECONDARY)
        .lineHeight(20)
        .margin({ top: 8, bottom: 14 })
        .alignSelf(ItemAlign.Start)
      Row() {
        Text('绑定手机')
          .fontSize(15)
          .fontColor(TEXT_PRIMARY)
        Blank()
        Text(this.maskPhone(this.loginPhone))
          .fontSize(14)
          .fontColor(TEXT_SECONDARY)
      }
      .width('100%')
    }
    .padding(16)
    .margin({ left: 16, right: 16, top: 16 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }

  @Builder
  SecurityOptions() {
    Column() {
      this.SwitchItem('短信登录保护', '登录时需要短信验证码', this.smsProtect, 0)
      this.SwitchItem('隐私信息保护', '手机号和地址默认脱敏显示', this.privacyProtect, 1)
      this.SwitchItem('支付二次确认', '提交订单前再次确认金额', this.payProtect, 2)
      this.SwitchItem('新设备提醒', '检测到新设备登录时提醒', this.deviceProtect, 3)
    }
    .margin({ left: 16, right: 16, top: 12 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }

  @Builder
  SwitchItem(title: string, subtitle: string, checked: boolean, type: number) {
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

      Toggle({ type: ToggleType.Switch, isOn: checked })
        .selectedColor(LUCKIN_BLUE)
        .onChange((value: boolean) => {
          if (type === 0) {
            this.smsProtect = value
          } else if (type === 1) {
            this.privacyProtect = value
          } else if (type === 2) {
            this.payProtect = value
          } else {
            this.deviceProtect = value
          }
        })
    }
    .padding({ left: 16, right: 16, top: 14, bottom: 14 })
    .border({ width: { bottom: 1 }, color: '#F0F2F5' })
  }

  @Builder
  DeviceCard() {
    Column() {
      Text('最近登录设备')
        .fontSize(18)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
        .alignSelf(ItemAlign.Start)
      Text('HUAWEI DevEco Preview')
        .fontSize(15)
        .fontColor(TEXT_PRIMARY)
        .margin({ top: 12 })
        .alignSelf(ItemAlign.Start)
      Text('当前设备 · 刚刚活跃')
        .fontSize(12)
        .fontColor(TEXT_SECONDARY)
        .margin({ top: 5 })
        .alignSelf(ItemAlign.Start)
    }
    .padding(16)
    .margin({ left: 16, right: 16, top: 12 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }

  @Builder
  ActionPanel() {
    Column() {
      Button('修改手机号', { type: ButtonType.Capsule })
        .width('100%')
        .height(44)
        .fontSize(15)
        .fontColor('#FFFFFF')
        .backgroundColor(LUCKIN_BLUE)
        .onClick(() => {
          router.pushUrl({ url: 'pages/ProfilePage' })
        })

      Button('清除登录状态', { type: ButtonType.Capsule })
        .width('100%')
        .height(44)
        .fontSize(15)
        .fontColor('#F04438')
        .backgroundColor('#FEF3F2')
        .margin({ top: 12 })
        .onClick(() => {
          AppStorage.SetOrCreate('isLoggedIn', false)
          AppStorage.SetOrCreate('loginPhone', '')
          promptAction.showToast({ message: '登录状态已清除', duration: 1600 })
        })
    }
    .padding(16)
    .margin({ left: 16, right: 16, top: 12 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }

  maskPhone(phone: string): string {
    if (phone.length === 11) {
      return phone.substring(0, 3) + '****' + phone.substring(7)
    }
    return '未绑定'
  }
}
