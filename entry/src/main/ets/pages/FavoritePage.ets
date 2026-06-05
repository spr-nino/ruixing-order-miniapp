import router from '@ohos.router';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

@Entry
@Component
struct FavoritePage {
  @State productList: Product[] = [
    { id: 1, name: '生椰拿铁', englishName: 'Raw Coconut Latte', price: 19.90, image: 'app.media.luckin_raw_coconut_latte' },
    { id: 2, name: '轻轻茉莉拿铁', englishName: 'Jasmine Latte', price: 18.90, image: 'app.media.luckin_light_jasmine_latte' },
    { id: 3, name: '橙C美式', englishName: 'Orange C Americano', price: 17.90, image: 'app.media.luckin_orange_c_americano' },
    { id: 4, name: '椰云瑞纳冰', englishName: 'Coconut Ice', price: 21.90, image: 'app.media.luckin_coconut_ice_hd' }
  ]

  build() {
    Column() {
      this.TopBar()
      Grid() {
        ForEach(this.productList, (product: Product) => {
          GridItem() {
            this.ProductItem(product)
          }
        })
      }
      .columnsTemplate('1fr 1fr')
      .columnsGap(12)
      .rowsGap(12)
      .padding({ left: 16, right: 16, top: 16 })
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
        .onClick(() => router.back())
      Text('我的收藏')
        .fontSize(18)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
      Blank().width(36)
    }
    .height(56)
    .padding({ left: 12, right: 12 })
    .backgroundColor('#FFFFFF')
  }

  @Builder
  ProductItem(product: Product) {
    Column() {
      Image($r(product.image))
        .width('100%')
        .height(136)
        .objectFit(ImageFit.Cover)
        .borderRadius(8)
      Text(product.name)
        .fontSize(15)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 8 })
        .maxLines(1)
      Text(product.englishName)
        .fontSize(10)
        .fontColor(TEXT_SECONDARY)
        .margin({ top: 3, bottom: 8 })
        .maxLines(1)
      Text(`¥${product.price.toFixed(2)}`)
        .fontSize(16)
        .fontColor(LUCKIN_BLUE)
        .fontWeight(FontWeight.Bold)
        .alignSelf(ItemAlign.Start)
    }
    .padding(8)
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
    .onClick(() => {
      router.pushUrl({ url: 'pages/ProductDetailPage', params: { productId: product.id } })
    })
  }
}

interface Product {
  id: number
  name: string
  englishName: string
  price: number
  image: string
}
