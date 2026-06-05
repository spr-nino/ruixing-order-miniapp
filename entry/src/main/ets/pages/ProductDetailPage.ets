import router from '@ohos.router';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

interface Product {
  id: number
  name: string
  englishName: string
  price: number
  isHot: boolean
  image: string
  description: string
}

@Entry
@Component
struct ProductDetailPage {
  private products: Product[] = [
    {
      id: 1,
      name: '生椰拿铁',
      englishName: 'Raw Coconut Latte',
      price: 19.90,
      isHot: true,
      image: 'app.media.luckin_raw_coconut_latte',
      description: '经典生椰风味，椰香轻盈，咖啡感顺滑。建议选择冰饮，口感更接近瑞幸点单里的清爽奶咖。'
    },
    {
      id: 2,
      name: '轻轻茉莉拿铁',
      englishName: 'Jasmine Latte',
      price: 18.90,
      isHot: true,
      image: 'app.media.luckin_light_jasmine_latte',
      description: '茉莉花香和奶咖融合，入口清新，适合想喝轻负担奶咖的人。'
    },
    {
      id: 3,
      name: '橙C美式',
      englishName: 'Orange C Americano',
      price: 17.90,
      isHot: true,
      image: 'app.media.luckin_orange_c_americano',
      description: '果汁感和美式咖啡结合，酸甜明亮，冰饮更清爽。'
    },
    {
      id: 4,
      name: '厚乳拿铁',
      englishName: 'Thick Milk Latte',
      price: 18.90,
      isHot: false,
      image: 'app.media.luckin_thick_milk_latte',
      description: '奶香更厚，咖啡风味柔和，适合喜欢醇厚口感的用户。'
    },
    {
      id: 5,
      name: '标准美式',
      englishName: 'Americano',
      price: 13.90,
      isHot: false,
      image: 'app.media.luckin_americano',
      description: '干净利落的咖啡风味，适合日常提神。'
    },
    {
      id: 6,
      name: '焦糖拿铁',
      englishName: 'Caramel Latte',
      price: 18.90,
      isHot: false,
      image: 'app.media.luckin_caramel_latte_hd',
      description: '焦糖香气明显，甜感温和，和奶咖很搭。'
    },
    {
      id: 7,
      name: '丝绒拿铁',
      englishName: 'Velvet Latte',
      price: 19.90,
      isHot: false,
      image: 'app.media.luckin_velvet_latte',
      description: '入口细腻，奶感柔滑，整体更偏轻甜。'
    },
    {
      id: 8,
      name: '抹茶好喝椰',
      englishName: 'Matcha Coconut Latte',
      price: 19.90,
      isHot: false,
      image: 'app.media.luckin_matcha_latte_hd',
      description: '抹茶香和椰乳组合，茶感清楚，尾调带一点椰香。'
    },
    {
      id: 9,
      name: '轻乳茉莉',
      englishName: 'Light Jasmine Milk Tea',
      price: 16.90,
      isHot: true,
      image: 'app.media.luckin_light_jasmine_latte',
      description: '茶香干净、奶感轻，适合不想喝太甜的人。'
    },
    {
      id: 10,
      name: '桃桃乌龙',
      englishName: 'Peach Oolong',
      price: 16.90,
      isHot: false,
      image: 'app.media.luckin_peach_oolong',
      description: '桃香和乌龙茶底结合，清甜但不厚重。'
    },
    {
      id: 11,
      name: '椰云瑞纳冰',
      englishName: 'Coconut Ice',
      price: 21.90,
      isHot: false,
      image: 'app.media.luckin_coconut_ice_hd',
      description: '冰沙质地细腻，椰香明显，适合夏天点单。'
    },
    {
      id: 12,
      name: '黑糖波波拿铁',
      englishName: 'Brown Sugar Boba Latte',
      price: 20.90,
      isHot: false,
      image: 'app.media.luckin_brown_sugar_boba_hd',
      description: '黑糖风味和波波口感更丰富，甜感会更明显。'
    },
    {
      id: 13,
      name: '西柚茉莉',
      englishName: 'Grapefruit Jasmine',
      price: 16.90,
      isHot: false,
      image: 'app.media.luckin_grapefruit_jasmine',
      description: '西柚果香搭配茉莉茶底，酸甜清爽。'
    },
    {
      id: 14,
      name: '芝士厚乳拿铁',
      englishName: 'Cheese Milk Latte',
      price: 20.90,
      isHot: false,
      image: 'app.media.luckin_cheese_latte',
      description: '芝士奶香更浓，和咖啡底融合后层次更明显。'
    }
  ]

  @State product: Product = {
    id: 1,
    name: '生椰拿铁',
    englishName: 'Raw Coconut Latte',
    price: 19.90,
    isHot: true,
    image: 'app.media.luckin_raw_coconut_latte',
    description: '经典生椰风味，椰香轻盈，咖啡感顺滑。建议选择冰饮，口感更接近瑞幸点单里的清爽奶咖。'
  }
  @State temperatureOptions: string[] = ['冰', '少冰', '热']
  @State selectedTemperature: number = 0
  @State sugarOptions: string[] = ['标准糖', '半糖', '少糖', '不另外加糖']
  @State selectedSugar: number = 3
  @State quantity: number = 1
  @State isCollected: boolean = false
  @State cartCount: number = 0

  aboutToAppear() {
    const params = router.getParams() as Record<string, number>
    if (params && params.productId) {
      this.product = this.findProduct(params.productId)
    }
  }

  build() {
    Column() {
      Scroll() {
        Column() {
          this.TopBar()
          this.ProductHero()
          this.ProductInfo()
          this.OptionGroup('温度', this.temperatureOptions, this.selectedTemperature, 0)
          this.OptionGroup('糖度', this.sugarOptions, this.selectedSugar, 1)
          this.QuantitySelector()
          this.ProductDescription()
        }
        .width('100%')
      }
      .layoutWeight(1)
      .width('100%')

      this.BottomActions()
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
        .textAlign(TextAlign.Start)
        .onClick(() => {
          router.back()
        })

      Text('商品详情')
        .fontSize(17)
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
  ProductHero() {
    Stack() {
      Column() {}
        .width('100%')
        .height(310)
        .backgroundColor('#EAF3FF')

      Image($r(this.product.image))
        .width('88%')
        .height(300)
        .objectFit(ImageFit.Contain)
        .alignSelf(ItemAlign.Center)

      if (this.product.isHot) {
        Text('人气推荐')
          .fontSize(12)
          .fontColor('#FFFFFF')
          .backgroundColor(LUCKIN_BLUE)
          .borderRadius(13)
          .padding({ left: 12, right: 12, top: 6, bottom: 6 })
          .position({ x: 18, y: 18 })
      }
    }
    .width('100%')
    .height(310)
  }

  @Builder
  ProductInfo() {
    Column() {
      Row() {
        Column() {
          Text(this.product.name)
            .fontSize(22)
            .fontColor(TEXT_PRIMARY)
            .fontWeight(FontWeight.Bold)
          Text(this.product.englishName)
            .fontSize(13)
            .fontColor(TEXT_SECONDARY)
            .margin({ top: 4 })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)

        Text(`¥${this.product.price.toFixed(2)}`)
          .fontSize(24)
          .fontColor(LUCKIN_BLUE)
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')
    }
    .padding({ left: 18, right: 18, top: 18, bottom: 14 })
    .backgroundColor('#FFFFFF')
  }

  @Builder
  OptionGroup(title: string, options: string[], selectedIndex: number, groupType: number) {
    Column() {
      Text(title)
        .fontSize(16)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 12 })
        .alignSelf(ItemAlign.Start)

      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(options, (option: string, index: number) => {
          Text(option)
            .fontSize(14)
            .fontColor(selectedIndex === index ? '#FFFFFF' : TEXT_PRIMARY)
            .padding({ left: 18, right: 18, top: 9, bottom: 9 })
            .backgroundColor(selectedIndex === index ? LUCKIN_BLUE : '#F2F4F7')
            .borderRadius(18)
            .margin({ right: 10, bottom: 10 })
            .onClick(() => {
              if (groupType === 0) {
                this.selectedTemperature = index
              } else {
                this.selectedSugar = index
              }
            })
        })
      }
      .width('100%')
    }
    .width('100%')
    .padding({ left: 18, right: 18, top: 16 })
    .backgroundColor('#FFFFFF')
    .margin({ top: 8 })
  }

  @Builder
  QuantitySelector() {
    Row() {
      Text('数量')
        .fontSize(16)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
      Blank()
      Text('-')
        .fontSize(22)
        .fontColor(this.quantity > 1 ? LUCKIN_BLUE : '#C0C7D2')
        .width(34)
        .height(34)
        .textAlign(TextAlign.Center)
        .lineHeight(34)
        .border({ width: 1, color: this.quantity > 1 ? LUCKIN_BLUE : '#D0D5DD', radius: 17 })
        .onClick(() => {
          if (this.quantity > 1) {
            this.quantity--
          }
        })

      Text(this.quantity.toString())
        .fontSize(17)
        .fontColor(TEXT_PRIMARY)
        .width(48)
        .textAlign(TextAlign.Center)

      Text('+')
        .fontSize(22)
        .fontColor('#FFFFFF')
        .width(34)
        .height(34)
        .textAlign(TextAlign.Center)
        .lineHeight(34)
        .backgroundColor(LUCKIN_BLUE)
        .borderRadius(17)
        .onClick(() => {
          this.quantity++
        })
    }
    .width('100%')
    .padding({ left: 18, right: 18, top: 16, bottom: 16 })
    .backgroundColor('#FFFFFF')
    .margin({ top: 8 })
  }

  @Builder
  ProductDescription() {
    Column() {
      Text('商品说明')
        .fontSize(16)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 8 })
        .alignSelf(ItemAlign.Start)

      Text(this.product.description)
        .fontSize(14)
        .fontColor(TEXT_SECONDARY)
        .lineHeight(23)
    }
    .width('100%')
    .padding({ left: 18, right: 18, top: 16, bottom: 28 })
    .backgroundColor('#FFFFFF')
    .margin({ top: 8 })
  }

  @Builder
  BottomActions() {
    Row() {
      Column() {
        Image($r(this.isCollected ? 'app.media.love' : 'app.media.favorite'))
          .width(23)
          .height(23)
          .fillColor(this.isCollected ? LUCKIN_BLUE : '#667085')
        Text(this.isCollected ? '已收藏' : '收藏')
          .fontSize(10)
          .fontColor(this.isCollected ? LUCKIN_BLUE : '#667085')
          .margin({ top: 3 })
      }
      .width(58)
      .alignItems(HorizontalAlign.Center)
      .onClick(() => {
        this.toggleCollection()
      })

      Stack() {
        Column() {
          Image($r('app.media.shopbag'))
            .width(23)
            .height(23)
            .fillColor('#667085')
          Text('购物袋')
            .fontSize(10)
            .fontColor('#667085')
            .margin({ top: 3 })
        }
        .alignItems(HorizontalAlign.Center)

        if (this.cartCount > 0) {
          Text(this.cartCount.toString())
            .fontSize(10)
            .fontColor('#FFFFFF')
            .width(18)
            .height(18)
            .textAlign(TextAlign.Center)
            .lineHeight(18)
            .backgroundColor('#F04438')
            .borderRadius(9)
            .position({ x: 31, y: -2 })
        }
      }
      .width(58)
      .height(44)
      .onClick(() => {
        router.pushUrl({ url: 'pages/ShoppingCartPage' })
      })

      Button(`加入购物袋  ¥${(this.product.price * this.quantity).toFixed(2)}`, { type: ButtonType.Capsule })
        .layoutWeight(1)
        .height(48)
        .fontSize(16)
        .fontColor('#FFFFFF')
        .backgroundColor(LUCKIN_BLUE)
        .margin({ left: 12 })
        .onClick(() => {
          this.addToCart()
        })
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 10, bottom: 10 })
    .backgroundColor('#FFFFFF')
    .border({ width: { top: 1 }, color: '#E5E7EB' })
  }

  findProduct(productId: number): Product {
    const matches = this.products.filter((item: Product) => item.id === productId)
    if (matches.length > 0) {
      return matches[0]
    }
    return this.products[0]
  }

  toggleCollection() {
    this.isCollected = !this.isCollected
  }

  addToCart() {
    this.cartCount += this.quantity
  }
}
