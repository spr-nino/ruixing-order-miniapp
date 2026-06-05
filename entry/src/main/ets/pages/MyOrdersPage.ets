import router from '@ohos.router';

const LUCKIN_BLUE: string = '#0052B8'
const PAGE_BG: string = '#F6F8FB'
const TEXT_PRIMARY: string = '#1F2A37'
const TEXT_SECONDARY: string = '#667085'

@Entry
@Component
struct MyOrdersPage {
  @State currentTab: number = 0
  @State tabs: string[] = ['全部', '进行中', '已完成']
  @State orders: Order[] = [
    {
      id: 1,
      orderNo: 'NO20260604001',
      status: '已完成',
      date: '2026-06-04 14:20',
      image: 'app.media.luckin_raw_coconut_latte',
      title: '生椰拿铁',
      spec: '冰 / 不另外加糖',
      total: 19.90,
      count: 1
    },
    {
      id: 2,
      orderNo: 'NO20260604002',
      status: '进行中',
      date: '2026-06-04 15:08',
      image: 'app.media.luckin_orange_c_americano',
      title: '橙C美式',
      spec: '少冰 / 标准糖',
      total: 17.90,
      count: 1
    }
  ]

  build() {
    Column() {
      this.TopBar()
      this.OrderTabs()
      this.OrderList()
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
        .fontColor('#FFFFFF')
        .width(36)
        .onClick(() => router.back())
      Text('我的订单')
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
  OrderTabs() {
    Row() {
      ForEach(this.tabs, (tab: string, index: number) => {
        Column() {
          Text(tab)
            .fontSize(15)
            .fontColor(this.currentTab === index ? LUCKIN_BLUE : TEXT_SECONDARY)
            .fontWeight(this.currentTab === index ? FontWeight.Bold : FontWeight.Normal)
            .padding({ top: 12, bottom: 9 })
          Column() {}
            .width(24)
            .height(3)
            .backgroundColor(this.currentTab === index ? LUCKIN_BLUE : '#FFFFFF')
            .borderRadius(2)
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Center)
        .onClick(() => {
          this.currentTab = index
        })
      })
    }
    .backgroundColor('#FFFFFF')
  }

  @Builder
  OrderList() {
    Scroll() {
      Column() {
        ForEach(this.getFilteredOrders(), (order: Order) => {
          this.OrderCard(order)
        })

        if (this.getFilteredOrders().length === 0) {
          Column() {
            Image($r('app.media.no_result'))
              .width(90)
              .height(90)
              .margin({ top: 100, bottom: 18 })
            Text('暂无订单')
              .fontSize(16)
              .fontColor(TEXT_SECONDARY)
          }
          .width('100%')
          .height(320)
          .alignItems(HorizontalAlign.Center)
        }
      }
      .padding({ top: 12, bottom: 20 })
    }
    .layoutWeight(1)
  }

  @Builder
  OrderCard(order: Order) {
    Column() {
      Row() {
        Text(order.orderNo)
          .fontSize(13)
          .fontColor(TEXT_SECONDARY)
          .layoutWeight(1)
        Text(order.status)
          .fontSize(12)
          .fontColor(order.status === '进行中' ? '#B54708' : '#027A48')
          .backgroundColor(order.status === '进行中' ? '#FFFAEB' : '#ECFDF3')
          .borderRadius(4)
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
      }
      .width('100%')
      .margin({ bottom: 12 })

      Row() {
        Image($r(order.image))
          .width(68)
          .height(68)
          .objectFit(ImageFit.Cover)
          .borderRadius(8)
          .margin({ right: 12 })

        Column() {
          Text(order.title)
            .fontSize(16)
            .fontColor(TEXT_PRIMARY)
            .fontWeight(FontWeight.Bold)
          Text(order.spec)
            .fontSize(12)
            .fontColor(TEXT_SECONDARY)
            .margin({ top: 5 })
          Text(order.date)
            .fontSize(12)
            .fontColor('#98A2B3')
            .margin({ top: 5 })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)

        Column() {
          Text(`¥${order.total.toFixed(2)}`)
            .fontSize(16)
            .fontColor(LUCKIN_BLUE)
            .fontWeight(FontWeight.Bold)
          Text(`x${order.count}`)
            .fontSize(12)
            .fontColor(TEXT_SECONDARY)
            .margin({ top: 5 })
        }
        .alignItems(HorizontalAlign.End)
      }
    }
    .padding(16)
    .margin({ left: 16, right: 16, bottom: 12 })
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }

  getFilteredOrders(): Order[] {
    if (this.currentTab === 1) {
      return this.orders.filter((order: Order) => order.status === '进行中')
    }
    if (this.currentTab === 2) {
      return this.orders.filter((order: Order) => order.status === '已完成')
    }
    return this.orders
  }
}

interface Order {
  id: number
  orderNo: string
  status: string
  date: string
  image: string
  title: string
  spec: string
  total: number
  count: number
}
