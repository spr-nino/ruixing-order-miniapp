import router from '@ohos.router';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const SIDE_BG: string = '#EEF2FA'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

@Entry
@Component
struct MenuPage {
  @State selectedGroupMark: string = 'coconut'
  @State selectedCategoryName: string = '生椰家族'
  @State selectedCategorySubtitle: string = '椰乳与生椰风味'
  @State searchKeyword: string = ''
  @State isSearching: boolean = false
  @State searchResults: Product[] = []
  @State visibleProducts: Product[] = []
  @State activeNavIndex: number = 1

  @State categories: Category[] = [
    { groupMark: 'coconut', name: '生椰家族', subtitle: '椰乳与生椰风味' },
    { groupMark: 'coffee', name: '经典咖啡', subtitle: '美式 / 拿铁 / 摩卡' },
    { groupMark: 'milk_tea', name: '轻乳茶', subtitle: '茶香轻乳' },
    { groupMark: 'ice', name: '瑞纳冰', subtitle: '冰沙甜品饮' },
    { groupMark: 'fruit_tea', name: '果茶系列', subtitle: '清爽水果茶' }
  ]

  @State products: Product[] = [
    { id: 1, groupMark: 'coconut', name: '生椰拿铁', englishName: 'Raw Coconut Latte', price: 19.90, image: 'app.media.luckin_raw_coconut_latte', tag: '热卖', description: '椰乳香气清爽，拿铁口感顺滑。' },
    { id: 8, groupMark: 'coconut', name: '抹茶好喝椰', englishName: 'Matcha Coconut Latte', price: 19.90, image: 'app.media.luckin_matcha_latte_hd', tag: '新品', description: '抹茶茶感搭配椰乳，入口清新。' },

    { id: 5, groupMark: 'coffee', name: '标准美式', englishName: 'Americano', price: 13.90, image: 'app.media.luckin_americano', tag: '经典', description: '咖啡风味干净利落，适合日常提神。' },
    { id: 4, groupMark: 'coffee', name: '厚乳拿铁', englishName: 'Thick Milk Latte', price: 18.90, image: 'app.media.luckin_thick_milk_latte', tag: '醇厚', description: '厚乳奶香突出，咖啡感柔和。' },
    { id: 2, groupMark: 'coffee', name: '轻轻茉莉拿铁', englishName: 'Jasmine Latte', price: 18.90, image: 'app.media.luckin_light_jasmine_latte', tag: '热卖', description: '茉莉香气和奶咖融合，清新不腻。' },
    { id: 3, groupMark: 'coffee', name: '橙C美式', englishName: 'Orange C Americano', price: 17.90, image: 'app.media.luckin_orange_c_americano', tag: '清爽', description: '橙香果汁感与美式咖啡结合。' },
    { id: 6, groupMark: 'coffee', name: '焦糖拿铁', englishName: 'Caramel Latte', price: 18.90, image: 'app.media.luckin_caramel_latte_hd', tag: '香甜', description: '焦糖香明显，甜感温和。' },
    { id: 7, groupMark: 'coffee', name: '丝绒拿铁', englishName: 'Velvet Latte', price: 19.90, image: 'app.media.luckin_velvet_latte', tag: '热卖', description: '口感细腻柔滑，奶感更顺。' },
    { id: 14, groupMark: 'coffee', name: '芝士厚乳拿铁', englishName: 'Cheese Milk Latte', price: 20.90, image: 'app.media.luckin_cheese_latte', tag: '新品', description: '芝士奶香浓郁，层次更明显。' },

    { id: 9, groupMark: 'milk_tea', name: '轻乳茉莉', englishName: 'Light Jasmine Milk Tea', price: 16.90, image: 'app.media.luckin_light_jasmine_latte', tag: '热卖', description: '茉莉茶香干净，奶感轻盈。' },
    { id: 15, groupMark: 'milk_tea', name: '茉莉轻乳茶', englishName: 'Jasmine Milk Tea', price: 15.90, image: 'app.media.luckin_grapefruit_jasmine', tag: '清爽', description: '茉莉茶底搭配轻乳，甜度轻。' },
    { id: 16, groupMark: 'milk_tea', name: '乌龙轻乳茶', englishName: 'Oolong Milk Tea', price: 16.90, image: 'app.media.luckin_peach_oolong', tag: '茶香', description: '乌龙茶香更明显，口感清透。' },

    { id: 11, groupMark: 'ice', name: '椰云瑞纳冰', englishName: 'Coconut Ice', price: 21.90, image: 'app.media.luckin_coconut_ice_hd', tag: '冰爽', description: '冰沙质地细腻，椰香明显。' },
    { id: 12, groupMark: 'ice', name: '黑糖波波瑞纳冰', englishName: 'Brown Sugar Boba Ice', price: 20.90, image: 'app.media.luckin_brown_sugar_boba_hd', tag: '甜品', description: '黑糖风味和波波口感丰富。' },
    { id: 17, groupMark: 'ice', name: '摩卡瑞纳冰', englishName: 'Mocha Ice', price: 20.90, image: 'app.media.luckin_mocha_hd', tag: '摩卡', description: '巧克力和咖啡香融合，甜品感强。' },

    { id: 10, groupMark: 'fruit_tea', name: '桃桃乌龙', englishName: 'Peach Oolong', price: 16.90, image: 'app.media.luckin_peach_oolong', tag: '果茶', description: '桃香搭配乌龙茶底，清甜不厚重。' },
    { id: 13, groupMark: 'fruit_tea', name: '西柚茉莉', englishName: 'Grapefruit Jasmine', price: 16.90, image: 'app.media.luckin_grapefruit_jasmine', tag: '果茶', description: '西柚果香配茉莉茶底，酸甜清爽。' }
  ]

  aboutToAppear() {
    this.switchCategory('coconut')
  }

  build() {
    Column() {
      this.SearchBar()
      Row() {
        if (!this.isSearching) {
          this.CategoryList()
        }
        this.ProductPanel()
      }
      .layoutWeight(1)
      .width('100%')
      this.BottomNavigation()
    }
    .width('100%')
    .height('100%')
    .backgroundColor(PAGE_BG)
  }

  @Builder
  SearchBar() {
    Row() {
      Row() {
        Image($r('app.media.search'))
          .width(17)
          .height(17)
          .margin({ left: 14, right: 8 })
          .fillColor('#8EA5CC')

        TextInput({ placeholder: '搜索咖啡、拿铁、果茶', text: this.searchKeyword })
          .height(42)
          .layoutWeight(1)
          .fontSize(14)
          .fontColor(TEXT_PRIMARY)
          .placeholderColor('#98A2B3')
          .backgroundColor('transparent')
          .type(InputType.Normal)
          .onChange((value: string) => {
            this.searchKeyword = value
            this.performSearch(value)
          })

        if (this.searchKeyword.length > 0) {
          Image($r('app.media.error'))
            .width(16)
            .height(16)
            .margin({ right: 12 })
            .onClick(() => this.clearSearch())
        }
      }
      .layoutWeight(1)
      .height(42)
      .backgroundColor('#EEF4FF')
      .borderRadius(21)

      Text('菜单')
        .fontSize(16)
        .fontColor(LUCKIN_BLUE)
        .fontWeight(FontWeight.Bold)
        .margin({ left: 12 })
    }
    .width('100%')
    .height(64)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
  }

  @Builder
  CategoryList() {
    Scroll() {
      Column() {
        ForEach(this.categories, (category: Category) => {
          Row() {
            Column() {
              if (this.selectedGroupMark === category.groupMark) {
                Column() {}
                  .width(4)
                  .height(36)
                  .backgroundColor(LUCKIN_BLUE)
                  .borderRadius(2)
              }
            }
            .width(10)
            .height('100%')
            .justifyContent(FlexAlign.Center)

            Column() {
              Text(category.name)
                .fontSize(14)
                .fontColor(this.selectedGroupMark === category.groupMark ? LUCKIN_BLUE : '#344054')
                .fontWeight(this.selectedGroupMark === category.groupMark ? FontWeight.Bold : FontWeight.Normal)
                .maxLines(1)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
              Text(`${this.getProductCount(category.groupMark)}款`)
                .fontSize(10)
                .fontColor('#98A2B3')
                .margin({ top: 4 })
            }
            .layoutWeight(1)
            .height('100%')
            .justifyContent(FlexAlign.Center)
            .alignItems(HorizontalAlign.Start)
            .padding({ left: 8, right: 6 })
          }
          .width('100%')
          .height(76)
          .backgroundColor(this.selectedGroupMark === category.groupMark ? '#FFFFFF' : SIDE_BG)
          .onClick(() => {
            this.switchCategory(category.groupMark)
            this.clearSearch()
          })
        }, (category: Category) => category.groupMark)
      }
      .width('100%')
    }
    .width(108)
    .height('100%')
    .backgroundColor(SIDE_BG)
    .scrollable(ScrollDirection.Vertical)
    .scrollBar(BarState.Off)
  }

  @Builder
  ProductPanel() {
    Scroll() {
      Column() {
        if (this.isSearching) {
          this.SearchHeader()
          if (this.searchResults.length > 0) {
            this.ProductList(this.searchResults)
          } else {
            this.EmptySearch()
          }
        } else {
          this.CategoryHeader()
          this.ProductList(this.visibleProducts)
        }
      }
      .width('100%')
      .padding({ bottom: 18 })
    }
    .layoutWeight(1)
    .height('100%')
    .backgroundColor(PAGE_BG)
    .scrollable(ScrollDirection.Vertical)
    .scrollBar(BarState.Auto)
    .edgeEffect(EdgeEffect.Spring)
  }

  @Builder
  CategoryHeader() {
    Row() {
      Column() {
        Text(this.selectedCategoryName)
          .fontSize(18)
          .fontColor(TEXT_PRIMARY)
          .fontWeight(FontWeight.Bold)
        Text(this.selectedCategorySubtitle)
          .fontSize(12)
          .fontColor(TEXT_SECONDARY)
          .margin({ top: 4 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Text(`${this.visibleProducts.length} 款`)
        .fontSize(12)
        .fontColor(LUCKIN_BLUE)
        .fontWeight(FontWeight.Bold)
        .padding({ left: 10, right: 10, top: 5, bottom: 5 })
        .backgroundColor('#EAF2FF')
        .borderRadius(12)
    }
    .width('100%')
    .padding({ left: 14, right: 12, top: 18, bottom: 10 })
  }

  @Builder
  SearchHeader() {
    Row() {
      Text('搜索结果')
        .fontSize(18)
        .fontColor(TEXT_PRIMARY)
        .fontWeight(FontWeight.Bold)
      Blank()
      Text('取消')
        .fontSize(14)
        .fontColor(LUCKIN_BLUE)
        .onClick(() => this.clearSearch())
    }
    .width('100%')
    .padding({ left: 14, right: 12, top: 18, bottom: 10 })
  }

  @Builder
  ProductList(list: Product[]) {
    Column() {
      ForEach(list, (product: Product) => {
        this.ProductRow(product)
      }, (product: Product) => `${product.groupMark}-${product.id}`)
    }
    .width('100%')
    .padding({ left: 10, right: 10 })
  }

  @Builder
  ProductRow(product: Product) {
    Row() {
      Stack() {
        Image($r(product.image))
          .width(92)
          .height(92)
          .objectFit(ImageFit.Contain)
        if (product.tag.length > 0) {
          Text(product.tag)
            .fontSize(10)
            .fontColor('#FFFFFF')
            .backgroundColor(LUCKIN_BLUE)
            .borderRadius(4)
            .padding({ left: 6, right: 6, top: 2, bottom: 2 })
            .position({ x: 0, y: 0 })
        }
      }
      .width(96)
      .height(96)
      .margin({ right: 10 })

      Column() {
        Text(product.name)
          .fontSize(16)
          .fontColor(TEXT_PRIMARY)
          .fontWeight(FontWeight.Bold)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Text(product.englishName)
          .fontSize(10)
          .fontColor('#98A2B3')
          .margin({ top: 3 })
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Text(product.description)
          .fontSize(11)
          .fontColor(TEXT_SECONDARY)
          .lineHeight(16)
          .margin({ top: 6 })
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Row() {
          Text(`¥${product.price.toFixed(2)}`)
            .fontSize(17)
            .fontColor(LUCKIN_BLUE)
            .fontWeight(FontWeight.Bold)
          Blank()
          Text('+')
            .width(28)
            .height(28)
            .fontSize(20)
            .fontColor('#FFFFFF')
            .fontWeight(FontWeight.Bold)
            .textAlign(TextAlign.Center)
            .lineHeight(28)
            .backgroundColor(LUCKIN_BLUE)
            .borderRadius(14)
        }
        .width('100%')
        .margin({ top: 8 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .padding({ left: 10, right: 10, top: 12, bottom: 12 })
    .margin({ bottom: 10 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
    .onClick(() => this.navigateToProductDetail(product.id))
  }

  @Builder
  EmptySearch() {
    Column() {
      Image($r('app.media.no_result'))
        .width(90)
        .height(90)
        .margin({ top: 76, bottom: 18 })
      Text(`没有找到“${this.searchKeyword}”`)
        .fontSize(15)
        .fontColor(TEXT_SECONDARY)
      Text('试试搜索：生椰、拿铁、美式、果茶')
        .fontSize(13)
        .fontColor('#98A2B3')
        .margin({ top: 8 })
    }
    .width('100%')
    .height(360)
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
      } else if (index === 2) {
        router.pushUrl({ url: 'pages/ShoppingCartPage' })
      } else if (index === 3) {
        router.pushUrl({ url: 'pages/MinePage' })
      }
    })
  }

  switchCategory(groupMark: string) {
    this.selectedGroupMark = groupMark
    const matched = this.categories.filter((category: Category) => category.groupMark === this.selectedGroupMark)
    const selected = matched.length > 0 ? matched[0] : this.categories[0]
    this.selectedCategoryName = selected.name
    this.selectedCategorySubtitle = selected.subtitle
    this.visibleProducts = this.getProductsByGroup(groupMark)
  }

  getProductsByGroup(groupMark: string): Product[] {
    return this.products.filter((product: Product) => product.groupMark === groupMark)
  }

  getProductCount(groupMark: string): number {
    return this.getProductsByGroup(groupMark).length
  }

  performSearch(keyword: string) {
    const trimmed = keyword.trim()
    if (trimmed.length === 0) {
      this.isSearching = false
      this.searchResults = []
      return
    }
    this.isSearching = true
    const searchLower = trimmed.toLowerCase()
    this.searchResults = this.products.filter((product: Product) => {
      return product.name.toLowerCase().includes(searchLower) ||
        product.englishName.toLowerCase().includes(searchLower) ||
        product.description.toLowerCase().includes(searchLower) ||
        product.groupMark.toLowerCase().includes(searchLower)
    })
  }

  clearSearch() {
    this.searchKeyword = ''
    this.isSearching = false
    this.searchResults = []
  }

  navigateToProductDetail(productId: number) {
    router.pushUrl({
      url: 'pages/ProductDetailPage',
      params: {
        productId: productId
      }
    })
  }
}

interface Category {
  groupMark: string
  name: string
  subtitle: string
}

interface Product {
  id: number
  groupMark: string
  name: string
  englishName: string
  price: number
  image: string
  tag: string
  description: string
}
