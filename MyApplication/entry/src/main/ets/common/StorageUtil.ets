import preferences from '@ohos.data.preferences'
import common from '@ohos.app.ability.common'

const STORE_NAME = 'user_store'
const KEY_TOKEN = 'token'
const KEY_USER_INFO = 'user_info'

class StorageUtil {
  private static instance: StorageUtil
  private store: preferences.Preferences | null = null

  private constructor() {
  }

  static getInstance(): StorageUtil {
    if (!StorageUtil.instance) {
      StorageUtil.instance = new StorageUtil()
    }
    return StorageUtil.instance
  }

  async init(context: common.Context): Promise<void> {
    if (this.store) {
      return
    }
    try {
      this.store = await preferences.getPreferences(context, STORE_NAME)
    } catch (error) {
      this.store = null
    }
  }

  async setToken(token: string): Promise<void> {
    if (!this.store) {
      return
    }
    try {
      await this.store.put(KEY_TOKEN, token)
      await this.store.flush()
    } catch (error) {
    }
  }

  async getToken(): Promise<string> {
    if (!this.store) {
      return ''
    }
    try {
      return await this.store.get(KEY_TOKEN, '') as string
    } catch (error) {
      return ''
    }
  }

  async setUserInfo(info: string): Promise<void> {
    if (!this.store) {
      return
    }
    try {
      await this.store.put(KEY_USER_INFO, info)
      await this.store.flush()
    } catch (error) {
    }
  }

  async getUserInfo(): Promise<string> {
    if (!this.store) {
      return ''
    }
    try {
      return await this.store.get(KEY_USER_INFO, '') as string
    } catch (error) {
      return ''
    }
  }

  async clearAll(): Promise<void> {
    if (!this.store) {
      return
    }
    try {
      await this.store.delete(KEY_TOKEN)
      await this.store.delete(KEY_USER_INFO)
      await this.store.flush()
    } catch (error) {
    }
  }
}

export default StorageUtil.getInstance()
