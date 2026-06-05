import router from '@ohos.router';
import promptAction from '@ohos.promptAction';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

@Entry
@Component
struct AddressManagePage {
  @State addresses: AddressItem[] = [
    { id: 1, name: '学校东门店', phone: '15219209758', detail: '广东省广州市大学城东门瑞幸咖啡', isDefault: true },
    { id: 2, name: '宿舍楼下', phone: '15219209758', detail: '广东省广州市大学城学生公寓 3 栋', isDefault: false },
    { id: 3, name: '图书馆门口', phone: '15219209758', detail: '广东省广州市大学城图书馆一楼取餐点', isDefault: false }
  ]
  @State receiverName: string = ''
  @State receiverPhone: string = ''
  @State receiverDetail: string = ''
  @State editingId: number = 0

  build() {
    Column() {
      this.TopBar()
      Scroll() {
        Column() {
          this.AddressList()
          this.EditPanel()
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
      Text('地址管理')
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
  AddressList() {
    Column() {
      ForEach(this.addresses, (item: AddressItem) => {
        this.AddressCard(item)
      })
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 16 })
  }

  @Builder
  AddressCard(item: AddressItem) {
    Column() {
      Row() {
        Text(item.name)
          .fontSize(16)
          .fontColor(TEXT_PRIMARY)
          .fontWeight(FontWeight.Bold)
        if (item.isDefault) {
          Text('默认')
            .fontSize(11)
            .fontColor('#FFFFFF')
            .backgroundColor(LUCKIN_BLUE)
            .borderRadius(4)
            .padding({ left: 6, right: 6, top: 3, bottom: 3 })
            .margin({ left: 8 })
        }
        Blank()
        Text('编辑')
          .fontSize(13)
          .fontColor(LUCKIN_BLUE)
          .onClick(() => {
            this.startEdit(item)
          })
      }
      .width('100%')

      Text(item.phone)
        .fontSize(13)
        .fontColor(TEXT_SECONDARY)
        .margin({ top: 6 })
        .alignSelf(ItemAlign.Start)

      Text(item.detail)
        .fontSize(14)
        .fontColor(TEXT_PRIMARY)
        .lineHeight(21)
        .margin({ top: 6, bottom: 12 })
        .alignSelf(ItemAlign.Start)

      Row() {
        Button(item.isDefault ? '已默认' : '设为默认', { type: ButtonType.Capsule })
          .width(92)
          .height(32)
          .fontSize(12)
          .fontColor(item.isDefault ? '#98A2B3' : LUCKIN_BLUE)
          .backgroundColor(item.isDefault ? '#F2F4F7' : '#EEF4FF')
          .onClick(() => {
            this.setDefault(item.id)
          })
        Button('删除', { type: ButtonType.Capsule })
          .width(72)
          .height(32)
          .fontSize(12)
          .fontColor('#F04438')
          .backgroundColor('#FEF3F2')
          .margin({ left: 8 })
          .onClick(() => {
            this.deleteAddress(item.id)
          })
      }
      .width('100%')
    }
    .padding(16)
    .margin({ bottom: 12 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }

  @Builder
  EditPanel() {
    Column() {
      Text(this.editingId === 0 ? '新增地址' : '编辑地址')
        .fontSize(18)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
        .alignSelf(ItemAlign.Start)
        .margin({ bottom: 12 })

      this.InputItem('联系人', '例如：学校东门店', this.receiverName, 0)
      this.InputItem('手机号', '请输入手机号', this.receiverPhone, 1)
      this.InputItem('详细地址', '请输入取餐/配送地址', this.receiverDetail, 2)

      Row() {
        Button(this.editingId === 0 ? '添加地址' : '保存地址', { type: ButtonType.Capsule })
          .layoutWeight(1)
          .height(44)
          .fontSize(15)
          .fontColor('#FFFFFF')
          .backgroundColor(LUCKIN_BLUE)
          .onClick(() => {
            this.saveAddress()
          })

        if (this.editingId !== 0) {
          Button('取消', { type: ButtonType.Capsule })
            .width(86)
            .height(44)
            .fontSize(15)
            .fontColor(TEXT_SECONDARY)
            .backgroundColor('#F2F4F7')
            .margin({ left: 10 })
            .onClick(() => {
              this.clearForm()
            })
        }
      }
      .width('100%')
      .margin({ top: 18 })
    }
    .padding(16)
    .margin({ left: 16, right: 16, top: 4 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }

  @Builder
  InputItem(label: string, placeholder: string, value: string, type: number) {
    Column() {
      Text(label)
        .fontSize(13)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Medium)
        .alignSelf(ItemAlign.Start)
        .margin({ top: 10, bottom: 6 })
      TextInput({ placeholder: placeholder, text: value })
        .fontSize(14)
        .fontColor(TEXT_PRIMARY)
        .placeholderColor('#98A2B3')
        .height(44)
        .padding({ left: 12, right: 12 })
        .backgroundColor('#F6F8FB')
        .borderRadius(8)
        .type(type === 1 ? InputType.PhoneNumber : InputType.Normal)
        .onChange((text: string) => {
          if (type === 0) {
            this.receiverName = text
          } else if (type === 1) {
            this.receiverPhone = text
          } else {
            this.receiverDetail = text
          }
        })
    }
    .width('100%')
  }

  startEdit(item: AddressItem) {
    this.editingId = item.id
    this.receiverName = item.name
    this.receiverPhone = item.phone
    this.receiverDetail = item.detail
  }

  saveAddress() {
    if (this.receiverName.trim().length === 0 || this.receiverPhone.length !== 11 || this.receiverDetail.trim().length === 0) {
      promptAction.showToast({ message: '请完整填写地址信息', duration: 1600 })
      return
    }
    if (this.editingId === 0) {
      const id = new Date().getTime()
      const newAddress: AddressItem = {
        id: id,
        name: this.receiverName,
        phone: this.receiverPhone,
        detail: this.receiverDetail,
        isDefault: this.addresses.length === 0
      }
      this.addresses = this.addresses.concat([newAddress])
    } else {
      this.addresses = this.addresses.map((item: AddressItem) => {
        if (item.id === this.editingId) {
          const edited: AddressItem = {
            id: item.id,
            name: this.receiverName,
            phone: this.receiverPhone,
            detail: this.receiverDetail,
            isDefault: item.isDefault
          }
          return edited
        }
        return item
      })
    }
    this.clearForm()
    promptAction.showToast({ message: '地址已保存', duration: 1600 })
  }

  setDefault(id: number) {
    this.addresses = this.addresses.map((item: AddressItem) => {
      const changed: AddressItem = {
        id: item.id,
        name: item.name,
        phone: item.phone,
        detail: item.detail,
        isDefault: item.id === id
      }
      return changed
    })
  }

  deleteAddress(id: number) {
    this.addresses = this.addresses.filter((item: AddressItem) => item.id !== id)
    if (this.addresses.length > 0 && this.addresses.filter((item: AddressItem) => item.isDefault).length === 0) {
      this.addresses[0].isDefault = true
      this.addresses = this.addresses.slice()
    }
  }

  clearForm() {
    this.editingId = 0
    this.receiverName = ''
    this.receiverPhone = ''
    this.receiverDetail = ''
  }
}

interface AddressItem {
  id: number
  name: string
  phone: string
  detail: string
  isDefault: boolean
}
