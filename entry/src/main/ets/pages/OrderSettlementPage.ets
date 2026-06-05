// OrderSettlementPage.ets
import router from '@ohos.router';
import promptAction from '@ohos.promptAction';

@Entry
@Component
struct OrderSettlementPage {
  // 地址信息
  @State address: Address = {
    name: '康刘勇',
    phone: '15219209751',
    isDefault: true,
    detail: '广东省广州市天河区珠吉街道100号'
  }

  // 地址列表
  @State addressList: Address[] = [
    {
      name: '康刘勇',
      phone: '15219209751',
      isDefault: true,
      detail: '广东省广州市天河区珠吉街道100号'
    },
    {
      name: '张三',
      phone: '13800138000',
      isDefault: false,
      detail: '北京市朝阳区建国门外大街1号'
    },
    {
      name: '李四',
      phone: '13900139000',
      isDefault: false,
      detail: '上海市浦东新区陆家嘴环路100号'
    }
  ]

  // 是否显示地址选择弹窗
  @State showAddressSelect: boolean = false
  // 是否显示新增地址弹窗
  @State showAddAddressDialog: boolean = false

  // 新增地址表单数据
  @State newAddress: NewAddress = {
    name: '',
    phone: '',
    detail: '',
    isDefault: false
  }

  // 订单商品列表
  @State orderItems: OrderItem[] = [
    {
      id: 1,
      name: '黑糖拿铁',
      description: '冷/半糖/无奶油',
      englishName: 'Brown Sugar Latte',
      price: 28.00,
      quantity: 1
    },
    {
      id: 2,
      name: '满杯百香果',
      description: '冰/标准',
      englishName: 'Passion Fruit & Coconut Jelly Jasmine ...',
      price: 17.00,
      quantity: 1
    },
    {
      id: 3,
      name: '椰子冰',
      description: '冰/无奶油',
      englishName: 'Coconut ice',

      price: 20.00,
      quantity: 3
    }
  ]

  // 订单总价
  @State totalPrice: number = 105.00

  // 商品总数量
  @State totalItems: number = 5

  // 计算总价和总数量
  calculateTotals() {
    this.totalPrice = this.orderItems.reduce((sum, item) => sum + (item.price * item.quantity), 0)
    this.totalItems = this.orderItems.reduce((sum, item) => sum + item.quantity, 0)
  }

  aboutToAppear() {
    this.calculateTotals()
  }

  build() {
    Stack() {
      // 主页面
      Column() {
        // 顶部栏
        this.TopBar()

        // 地址选择区域
        this.AddressSection()

        // 订单信息区域
        this.OrderInfoSection()

        // 底部结算区域
        this.BottomSettlement()
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F5F5')

      // 地址选择弹窗
      if (this.showAddressSelect) {
        this.AddressSelectDialog()
      }

      // 新增地址弹窗
      if (this.showAddAddressDialog) {
        this.AddAddressDialog()
      }
    }
  }

  // 顶部栏
  @Builder
  TopBar() {
    Row() {
      // 返回按钮
      Row() {
        Text('<返回')
          .fontSize(16)
          .fontColor('#333333')
      }
      .onClick(() => {
        router.back()
      })

      // 标题
      Text('订单结算')
        .fontSize(18)
        .fontColor('#333333')
        .fontWeight(FontWeight.Bold)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)

      // 占位
      Text(' ')
        .fontSize(16)
        .width(40)
    }
    .width('100%')
    .padding({ left: 16, right: 16 })
    .height(56)
    .backgroundColor('#FFFFFF')
  }

  // 地址选择区域
  @Builder
  AddressSection() {
    Column() {
      // 标题
      Row() {
        Text('选择地址')
          .fontSize(16)
          .fontColor('#333333')
          .fontWeight(FontWeight.Medium)

        Blank()

        // 编辑按钮
        Text('编辑')
          .fontSize(14)
          .fontColor('#666666')
          .onClick(() => {
            this.showAddressSelect = true
          })
      }
      .width('100%')
      .padding({ bottom: 12 })

      // 地址信息
      Row() {
        Column() {
          // 姓名和电话
          Row() {
            Text(this.address.name)
              .fontSize(16)
              .fontColor('#333333')
              .fontWeight(FontWeight.Medium)
              .margin({ right: 12 })

            Text(this.address.phone)
              .fontSize(16)
              .fontColor('#333333')

            Blank()

            // 默认地址标签
            if (this.address.isDefault) {
              Text('默认')
                .fontSize(12)
                .fontColor('#FFFFFF')
                .backgroundColor('#FF6B6B')
                .borderRadius(2)
                .padding({ left: 6, right: 6, top: 2, bottom: 2 })
            }
          }
          .width('100%')
          .margin({ bottom: 8 })

          // 详细地址
          Text(this.address.detail)
            .fontSize(14)
            .fontColor('#666666')
            .lineHeight(20)
        }
        .layoutWeight(1)

        // 右侧箭头
        Text('>')
          .fontSize(16)
          .fontColor('#999999')
          .margin({ left: 8 })
      }
      .width('100%')
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 16, bottom: 16 })
    .backgroundColor('#FFFFFF')
  }

  // 订单信息区域
  @Builder
  OrderInfoSection() {
    Column() {
      // 标题
      Text('订单信息')
        .fontSize(16)
        .fontColor('#333333')
        .fontWeight(FontWeight.Medium)
        .margin({ bottom: 12 })
        .alignSelf(ItemAlign.Start)

      // 商品列表
      ForEach(this.orderItems, (item: OrderItem) => {
        this.OrderItem(item)
      })
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 16, bottom: 16 })
    .backgroundColor('#FFFFFF')
    .margin({ top: 8 })
  }

  // 单个订单商品项
  @Builder
  OrderItem(item: OrderItem) {
    Column() {
      Row() {
        // 商品信息
        Column() {
          // 商品名称
          Text(item.name)
            .fontSize(16)
            .fontColor('#333333')
            .fontWeight(FontWeight.Medium)
            .margin({ bottom: 4 })

          // 规格描述
          Text(item.description)
            .fontSize(12)
            .fontColor('#666666')
            .margin({ bottom: 4 })

          // 英文名称
          Text(item.englishName)
            .fontSize(12)
            .fontColor('#999999')
            .margin({ bottom: 8 })
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
        }
        .layoutWeight(1)

        // 价格和数量
        Column() {
          // 价格
          Row() {
            Text('￥')
              .fontSize(12)
              .fontColor('#FF6B6B')
              .fontWeight(FontWeight.Medium)
              .margin({ right: 2 })

            Text(item.price.toFixed(2))
              .fontSize(16)
              .fontColor('#FF6B6B')
              .fontWeight(FontWeight.Medium)
          }
          .justifyContent(FlexAlign.End)
          .margin({ bottom: 4 })

          // 数量
          Row() {
            Text('x')
              .fontSize(12)
              .fontColor('#666666')

            Text(item.quantity.toString())
              .fontSize(12)
              .fontColor('#666666')
          }
          .justifyContent(FlexAlign.End)
        }
        .alignItems(HorizontalAlign.End)
      }
      .width('100%')
    }
    .width('100%')
    .padding({ top: 12, bottom: 12 })
  }

  // 底部结算区域
  @Builder
  BottomSettlement() {
    Column() {
      // 商品总数和总价
      Row() {
        Text(`共计${this.totalItems}件商品`)
          .fontSize(16)
          .fontColor('#333333')
          .fontWeight(FontWeight.Medium)

        Blank()

        Row() {
          Text('订单金额：')
            .fontSize(16)
            .fontColor('#333333')
            .fontWeight(FontWeight.Medium)

          Row() {
            Text('￥')
              .fontSize(20)
              .fontColor('#FF6B6B')
              .fontWeight(FontWeight.Bold)

            Text(this.totalPrice.toFixed(0))  // 图片中显示整数
              .fontSize(20)
              .fontColor('#FF6B6B')
              .fontWeight(FontWeight.Bold)
          }
        }
      }
      .width('100%')
      .padding({ bottom: 12 })

      // 立即结算按钮
      Column() {
        Text('立即结算')
          .fontSize(18)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Medium)
      }
      .width('100%')
      .height(50)
      .backgroundColor('#007AFF')
      .borderRadius(8)
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .onClick(() => {
        this.immediateSettlement()
      })
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 16, bottom: 20 })
    .backgroundColor('#FFFFFF')
    .margin({ top: 8 })
  }

  // 地址选择弹窗
  @Builder
  AddressSelectDialog() {
    // 半透明背景遮罩
    Column() {
      // 空白区域点击关闭弹窗
      Blank()
        .layoutWeight(1)
        .onClick(() => {
          this.showAddressSelect = false
        })

      // 弹窗内容
      Column() {
        // 弹窗标题
        Row() {
          Text('选择地址')
            .fontSize(18)
            .fontColor('#333333')
            .fontWeight(FontWeight.Bold)
            .layoutWeight(1)
            .textAlign(TextAlign.Center)

          // 关闭按钮
          Text('×')
            .fontSize(24)
            .fontColor('#666666')
            .onClick(() => {
              this.showAddressSelect = false
            })
        }
        .width('100%')
        .padding({ bottom: 16 })

        // 地址列表
        Scroll() {
          Column() {
            ForEach(this.addressList, (addressItem: Address, index: number) => {
              this.AddressListItem(addressItem, index)
            })
          }
          .width('100%')
        }
        .layoutWeight(1)
        .margin({ bottom: 16 })

        // 新增地址按钮
        Column() {
          Text('新增地址')
            .fontSize(16)
            .fontColor('#FFFFFF')
            .fontWeight(FontWeight.Medium)
        }
        .width('100%')
        .height(50)
        .backgroundColor('#007AFF')
        .borderRadius(8)
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
        .onClick(() => {
          this.showAddAddressDialog = true
        })
      }
      .width('100%')
      .height('60%')
      .backgroundColor('#FFFFFF')
      .borderRadius({ topLeft: 16, topRight: 16 })
      .padding({ left: 16, right: 16, top: 20, bottom: 20 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('rgba(0, 0, 0, 0.5)')
  }

  // 地址列表项
  @Builder
  AddressListItem(addressItem: Address, index: number) {
    Column() {
      Row() {
        Column() {
          // 姓名和电话
          Row() {
            Text(addressItem.name)
              .fontSize(16)
              .fontColor('#333333')
              .fontWeight(FontWeight.Medium)
              .margin({ right: 12 })

            Text(addressItem.phone)
              .fontSize(16)
              .fontColor('#333333')

            Blank()

            // 默认地址标签
            if (addressItem.isDefault) {
              Text('默认')
                .fontSize(12)
                .fontColor('#FFFFFF')
                .backgroundColor('#FF6B6B')
                .borderRadius(2)
                .padding({ left: 6, right: 6, top: 2, bottom: 2 })
            }
          }
          .width('100%')
          .margin({ bottom: 8 })

          // 详细地址
          Text(addressItem.detail)
            .fontSize(14)
            .fontColor('#666666')
            .lineHeight(20)
        }
        .layoutWeight(1)
      }
      .width('100%')
    }
    .width('100%')
    .padding({ top: 12, bottom: 12 })
    .backgroundColor('#FFFFFF')
    .border({ width: { bottom: 1 }, color: '#F0F0F0' })
    .onClick(() => {
      this.selectAddress(index)
    })
  }

  // 新增地址弹窗
  @Builder
  AddAddressDialog() {
    // 半透明背景遮罩
    Column() {
      // 空白区域点击关闭弹窗
      Blank()
        .layoutWeight(1)
        .onClick(() => {
          this.cancelAddAddress()
        })

      // 弹窗内容
      Column() {
        // 弹窗标题
        Row() {
          Text('新增地址')
            .fontSize(18)
            .fontColor('#333333')
            .fontWeight(FontWeight.Bold)
            .layoutWeight(1)
            .textAlign(TextAlign.Center)

          // 关闭按钮
          Text('×')
            .fontSize(24)
            .fontColor('#666666')
            .onClick(() => {
              this.cancelAddAddress()
            })
        }
        .width('100%')
        .padding({ bottom: 20 })

        // 表单内容
        Column() {
          // 姓名
          Column() {
            Text('姓名')
              .fontSize(16)
              .fontColor('#333333')
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 8 })

            TextInput({ placeholder: '请输入收货人姓名', text: this.newAddress.name })
              .placeholderColor('#999999')
              .fontColor('#333333')
              .fontSize(16)
              .backgroundColor('#F5F5F5')
              .borderRadius(8)
              .padding({ left: 12, right: 12 })
              .height(48)
              .onChange((value: string) => {
                this.newAddress.name = value
              })
          }
          .margin({ bottom: 16 })

          // 电话
          Column() {
            Text('电话')
              .fontSize(16)
              .fontColor('#333333')
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 8 })

            TextInput({ placeholder: '请输入手机号码', text: this.newAddress.phone })
              .placeholderColor('#999999')
              .fontColor('#333333')
              .fontSize(16)
              .backgroundColor('#F5F5F5')
              .borderRadius(8)
              .padding({ left: 12, right: 12 })
              .height(48)
              .type(InputType.Number)
              .maxLength(11)
              .onChange((value: string) => {
                this.newAddress.phone = value
              })
          }
          .margin({ bottom: 16 })

          // 详细地址
          Column() {
            Text('详细地址')
              .fontSize(16)
              .fontColor('#333333')
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 8 })

            TextInput({ placeholder: '请输入详细地址', text: this.newAddress.detail })
              .placeholderColor('#999999')
              .fontColor('#333333')
              .fontSize(16)
              .backgroundColor('#F5F5F5')
              .borderRadius(8)
              .padding({ left: 12, right: 12 })
              .height(100)
              .onChange((value: string) => {
                this.newAddress.detail = value
              })
          }
          .margin({ bottom: 20 })

          // 设为默认地址选项
          Row() {
            Text('设为默认地址')
              .fontSize(16)
              .fontColor('#333333')
              .fontWeight(FontWeight.Medium)
              .layoutWeight(1)

            // 开关
            Toggle({ type: ToggleType.Checkbox, isOn: this.newAddress.isDefault })
              .selectedColor('#007AFF')
              .switchPointColor('#FFFFFF')
              .onChange((isOn: boolean) => {
                this.newAddress.isDefault = isOn
              })
          }
          .width('100%')
          .margin({ bottom: 20 })
        }
        .width('100%')
        .padding({ left: 16, right: 16 })

        // 保存按钮
        Column() {
          Text('保存地址')
            .fontSize(18)
            .fontColor('#FFFFFF')
            .fontWeight(FontWeight.Medium)
        }
        .width('100%')
        .height(50)
        .backgroundColor('#007AFF')
        .borderRadius(8)
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
        .onClick(() => {
          this.saveNewAddress()
        })
      }
      .width('100%')
      .height('70%')
      .backgroundColor('#FFFFFF')
      .borderRadius({ topLeft: 16, topRight: 16 })
      .padding({ top: 20, bottom: 20 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('rgba(0, 0, 0, 0.5)')
  }

  // 选择地址
  selectAddress(index: number) {
    this.address = this.addressList[index]
    this.showAddressSelect = false
  }

  // 保存新地址
  saveNewAddress() {
    // 表单验证
    if (!this.newAddress.name.trim()) {
      this.showToast('请输入收货人姓名')
      return
    }

    if (!this.newAddress.phone.trim()) {
      this.showToast('请输入手机号码')
      return
    }

    if (!/^1[3-9]\d{9}$/.test(this.newAddress.phone)) {
      this.showToast('请输入正确的手机号码')
      return
    }

    if (!this.newAddress.detail.trim()) {
      this.showToast('请输入详细地址')
      return
    }

    // 如果设置为默认地址，先取消其他地址的默认状态
    if (this.newAddress.isDefault) {
      this.addressList.forEach(item => {
        item.isDefault = false
      })
    }

    // 创建新地址
    const newAddress: Address = {
      name: this.newAddress.name,
      phone: this.newAddress.phone,
      detail: this.newAddress.detail,
      isDefault: this.newAddress.isDefault
    }

    // 添加到地址列表
    this.addressList.push(newAddress)

    // 如果设置为默认地址，立即选中
    if (this.newAddress.isDefault) {
      this.address = newAddress
    }

    // 重置表单
    this.newAddress = {
      name: '',
      phone: '',
      detail: '',
      isDefault: false
    }

    // 显示成功提示
    this.showToast('地址添加成功')

    // 关闭弹窗
    this.showAddAddressDialog = false

    // 刷新地址列表
    this.addressList = [...this.addressList]
  }

  // 取消新增地址
  cancelAddAddress() {
    // 重置表单
    this.newAddress = {
      name: '',
      phone: '',
      detail: '',
      isDefault: false
    }
    this.showAddAddressDialog = false
  }

  // 显示提示
  showToast(message: string) {
    try {
      promptAction.showToast({
        message: message,
        duration: 2000
      })
    } catch (error) {
      console.log('显示提示失败:', error)
    }
  }

  // 立即结算
  immediateSettlement() {
    console.log('立即结算')
    console.log('订单总价:', this.totalPrice)
  }
}

// 地址接口
interface Address {
  name: string
  phone: string
  isDefault: boolean
  detail: string
}

// 新增地址表单接口
interface NewAddress {
  name: string
  phone: string
  detail: string
  isDefault: boolean
}

// 订单商品接口
interface OrderItem {
  id: number
  name: string
  description: string
  englishName: string
  price: number
  quantity: number
}