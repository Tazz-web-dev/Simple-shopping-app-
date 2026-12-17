import { preferences } from '@kit.ArkData';
import { common } from '@kit.AbilityKit';

const STORE_NAME: string = 'shop_store';

/**
 * Tiny wrapper that keeps addresses and orders on the device between app launches.
 */
export default class ShopStorage {
  static async load(context: common.UIAbilityContext, key: string, defaultValue: string): Promise<string> {
    try {
      const store: preferences.Preferences = await preferences.getPreferences(context, STORE_NAME);
      const value: preferences.ValueType = await store.get(key, defaultValue);
      return value as string;
    } catch (e) {
      return defaultValue;
    }
  }

  static async save(context: common.UIAbilityContext, key: string, value: string): Promise<void> {
    try {
      const store: preferences.Preferences = await preferences.getPreferences(context, STORE_NAME);
      await store.put(key, value);
      await store.flush();
    } catch (e) {
      // ignore: the app keeps working, the data is just not remembered.
    }
  }
}
