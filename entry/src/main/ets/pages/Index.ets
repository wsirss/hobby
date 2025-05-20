@Entry
@Component
struct Index {
  @State currentIndex: number = 0
  @State pageVisible: boolean = false;

  onPageShow() {
    this.pageVisible = true;
  }

  onPageHide() {
    this.pageVisible = false;
  }

  @Builder
  EndBar(title: string, selectIcon: Resource, unSelectIcon: Resource, index: number) {
    Column() {
      Image(this.currentIndex == index ? selectIcon : unSelectIcon)
        .width(26)
        .height(26)
        .margin(5)
      Text(title)
        .fontColor(this.currentIndex == index ? "#FF3551" : "#000000")
    }
  }

  build() {
    Column() {
      Tabs() {
        TabContent() {
        }.tabBar(this.EndBar("首页", $r("app.media.ic_home_on"), $r("app.media.ic_home_off"), 0))

        TabContent() {
        }.tabBar(this.EndBar("活动", $r("app.media.ic_event_on"), $r("app.media.ic_event_off"), 1))

        TabContent() {
        }.tabBar(this.EndBar("好友", $r("app.media.ic_friends_on"), $r("app.media.ic_friends_off"), 2))

        TabContent() {
        }.tabBar(this.EndBar("我的", $r("app.media.ic_mine_on"), $r("app.media.ic_mine_off"), 3))
      }
      .barPosition(BarPosition.End)
      .barHeight("10%")
      .width("100%")
      .height("100%")
      .onChange((index: number) => {
        this.currentIndex = index
      })

    }
    .width("100%")
    .height("100%")
  }
}