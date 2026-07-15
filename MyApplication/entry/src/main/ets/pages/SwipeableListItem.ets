import { SwipeableListItemContent } from '../components/SwipeableListItemContent'

@Entry
@Component
struct Index {
  build() {
    Column() {
      SwipeableListItemContent()
    }
    .width('100%')
    .height('100%')
  }
}
