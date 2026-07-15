import { ProfileContent } from '../components/ProfileContent'

@Entry
@Component
struct Profile {
  build() {
    Column() {
      ProfileContent()
    }
    .width('100%')
    .height('100%')
  }
}
