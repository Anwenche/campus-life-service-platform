import { SettingsContent } from '../components/SettingsContent'

@Entry
@Component
struct Settings {
  build() {
    Column() {
      SettingsContent()
    }
    .width('100%')
    .height('100%')
  }
}
