import router from '@ohos.router';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

@Entry
@Component
struct CoffeeSearchPage {
  @State searchKeyword: string = ''
  @State searchHistory: string[] = ['生椰', '拿铁', '美式']
  @State searchResults: Product[] = []

  private allProducts: Product[] = [
    { id: 1, name: '生椰拿铁', englishName: 'Raw Coconut Latte', price: 19.90, isHot: true, image: 'app.media.luckin_raw_coconut_latte' },
    { id: 2, name: '轻轻茉莉拿铁', englishName: 'Jasmine Latte', price: 18.90, isHot: true, image: 'app.media.luckin_light_jasmine_latte' },
    { id: 3, name: '橙C美式', englishName: 'Orange C Americano', price: 17.90, isHot: true, image: 'app.media.luckin_orange_c_americano' },
    { id: 4, name: '厚乳拿铁', englishName: 'Thick Milk Latte', price: 18.90, isHot: false, image: 'app.media.luckin_thick_milk_latte' },
    { id: 5, name: '标准美式', englishName: 'Americano', price: 13.90, isHot: false, image: 'app.media.luckin_americano' },
    { id: 6, name: '焦糖拿铁', englishName: 'Caramel Latte', price: 18.90, isHot: false, image: 'app.media.luckin_caramel_latte_hd' },
    { id: 7, name: '丝绒拿铁', englishName: 'Velvet Latte', price: 19.90, isHot: false, image: 'app.media.luckin_velvet_latte' },
    { id: 8, name: '抹茶好喝椰', englishName: 'Matcha Coconut Latte', price: 19.90, isHot: false, image: 'app.media.luckin_matcha_latte_hd' },
    { id: 9, name: '轻乳茉莉', englishName: 'Light Jasmine Milk Tea', price: 16.90, isHot: true, image: 'app.media.luckin_light_jasmine_latte' },
    { id: 10, name: '桃桃乌龙', englishName: 'Peach Oolong', price: 16.90, isHot: false, image: 'app.media.luckin_peach_oolong' },
    { id: 11, name: '椰云瑞纳冰', englishName: 'Coconut Ice', price: 21.90, isHot: false, image: 'app.media.luckin_coconut_ice_hd' },
    { id: 12, name: '黑糖波波拿铁', englishName: 'Brown Sugar Boba Latte', price: 20.90, isHot: false, image: 'app.media.luckin_brown_sugar_boba_hd' },
    { id: 13, name: '西柚茉莉', englishName: 'Grapefruit Jasmine', price: 16.90, isHot: false, image: 'app.media.luckin_grapefruit_jasmine' },
    { id: 14, name: '芝士厚乳拿铁', englishName: 'Cheese Milk Latte', price: 20.90, isHot: false, image: 'app.media.luckin_cheese_latte' }
  ]

  aboutToAppear() {
    const params = router.getParams() as Record<string, string>
    if (params && params.keyword) {
      this.searchKeyword = params.keyword
    }
    this.performSearch(this.searchKeyword)
  }

  build() {
    Column() {
      this.TopSearchBar()

      if (this.searchKeyword.trim().length === 0) {
        this.SearchHistoryTags()
      }

      this.SearchResults()
    }
    .width('100%')
    .height('100%')
    .backgroundColor(PAGE_BG)
  }

  @Builder
  TopSearchBar() {
    Row() {
      Text('‹')
        .fontSize(30)
        .fontColor(TEXT_PRIMARY)
        .width(30)
        .height(44)
        .onClick(() => {
          router.back()
        })

      Row() {
        Image($r('app.media.search'))
          .width(17)
          .height(17)
          .margin({ left: 14, right: 8 })
          .fillColor(LUCKIN_BLUE)

        TextInput({
          placeholder: '搜索咖啡、拿铁、果茶',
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
            this.performSearch(value)
          })

        if (this.searchKeyword.length > 0) {
          Image($r('app.media.error'))
            .width(15)
            .height(15)
            .margin({ right: 14 })
            .onClick(() => {
              this.clearSearch()
            })
        }
      }
      .layoutWeight(1)
      .height(42)
      .backgroundColor('#EEF4FF')
      .borderRadius(21)
      .margin({ left: 6, right: 12 })

      Text('取消')
        .fontSize(14)
        .fontColor(TEXT_SECONDARY)
        .onClick(() => {
          router.back()
        })
    }
    .width('100%')
    .height(64)
    .padding({ left: 12, right: 16 })
    .backgroundColor('#FFFFFF')
  }

  @Builder
  SearchHistoryTags() {
    Column() {
      Row() {
        Text('热门搜索')
          .fontSize(16)
          .fontColor(TEXT_PRIMARY)
          .fontWeight(FontWeight.Bold)
        Blank()
        Text('清空')
          .fontSize(13)
          .fontColor('#98A2B3')
          .onClick(() => {
            this.searchHistory = []
          })
      }
      .width('100%')
      .margin({ bottom: 12 })

      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(this.searchHistory, (item: string) => {
          Text(item)
            .fontSize(14)
            .fontColor(TEXT_PRIMARY)
            .padding({ left: 14, right: 14, top: 8, bottom: 8 })
            .backgroundColor('#FFFFFF')
            .borderRadius(18)
            .margin({ right: 8, bottom: 8 })
            .onClick(() => {
              this.searchKeyword = item
              this.performSearch(item)
            })
        })
      }
      .width('100%')
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 18, bottom: 8 })
  }

  @Builder
  SearchResults() {
    Scroll() {
      Column() {
        if (this.searchKeyword.trim().length > 0) {
          Row() {
            Text(`搜索“${this.searchKeyword}”`)
              .fontSize(16)
              .fontColor(TEXT_PRIMARY)
              .fontWeight(FontWeight.Bold)
            Blank()
            Text(`${this.searchResults.length} 个结果`)
              .fontSize(12)
              .fontColor(TEXT_SECONDARY)
          }
          .width('100%')
          .padding({ left: 16, right: 16, top: 16, bottom: 10 })
        }

        if (this.searchKeyword.trim().length > 0 && this.searchResults.length === 0) {
          Column() {
            Image($r('app.media.no_result'))
              .width(90)
              .height(90)
              .margin({ top: 90, bottom: 18 })
            Text('没有找到相关饮品')
              .fontSize(15)
              .fontColor(TEXT_SECONDARY)
            Text('可以试试“生椰”“拿铁”“美式”')
              .fontSize(13)
              .fontColor('#98A2B3')
              .margin({ top: 8 })
          }
          .width('100%')
          .height(360)
          .alignItems(HorizontalAlign.Center)
        } else {
          Grid() {
            ForEach(this.searchResults, (product: Product) => {
              GridItem() {
                this.ProductItem(product)
              }
            })
          }
          .columnsTemplate('1fr 1fr')
          .columnsGap(12)
          .rowsGap(12)
          .padding({ left: 16, right: 16, bottom: 20 })
        }
      }
    }
    .layoutWeight(1)
    .width('100%')
  }

  @Builder
  ProductItem(product: Product) {
    Column() {
      Stack() {
        Image($r(product.image))
          .width('100%')
          .height(136)
          .objectFit(ImageFit.Cover)
          .borderRadius(8)

        if (product.isHot) {
          Text('热卖')
            .fontSize(10)
            .fontColor('#FFFFFF')
            .backgroundColor(LUCKIN_BLUE)
            .borderRadius(4)
            .padding({ left: 6, right: 6, top: 3, bottom: 3 })
            .position({ x: 8, y: 8 })
        }
      }
      .width('100%')
      .height(136)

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
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
    .onClick(() => {
      router.pushUrl({ url: 'pages/ProductDetailPage', params: { productId: product.id } })
    })
  }

  performSearch(keyword: string) {
    if (keyword.trim() === '') {
      this.searchResults = []
      return
    }
    const searchLower = keyword.toLowerCase().trim()
    this.searchResults = this.allProducts.filter((product: Product) => {
      return product.name.toLowerCase().includes(searchLower) ||
        product.englishName.toLowerCase().includes(searchLower)
    })
  }

  clearSearch() {
    this.searchKeyword = ''
    this.searchResults = []
  }
}

interface Product {
  id: number
  name: string
  englishName: string
  price: number
  isHot: boolean
  image: string
}
