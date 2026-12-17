import { formBindingData, FormExtensionAbility, formProvider } from '@kit.FormKit';
import { Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';

/**
 * One "deal of the day" shown on the home-screen widget.
 * productId must match an id in ClassifyViewModel.ets; imageKey is handled in WidgetCard.ets.
 */
class FeaturedDeal {
  productId: string;
  name: string;
  price: string;
  imageKey: string;

  constructor(productId: string, name: string, price: string, imageKey: string) {
    this.productId = productId;
    this.name = name;
    this.price = price;
    this.imageKey = imageKey;
  }
}

const DEALS: FeaturedDeal[] = [
  new FeaturedDeal('1', 'Wireless Earbuds', '¥199', 'earbuds'),
  new FeaturedDeal('8', 'Running Shoes', '¥329', 'shoes'),
  new FeaturedDeal('14', 'Scented Candle', '¥35', 'candle')
];

function buildFormData(): formBindingData.FormBindingData {
  // rotate the featured product every day
  const dayIndex: number = Math.floor(Date.now() / 86400000) % DEALS.length;
  const deal: FeaturedDeal = DEALS[dayIndex];
  const data: Record<string, string> = {
    'productId': deal.productId,
    'productName': deal.name,
    'price': deal.price,
    'imageKey': deal.imageKey
  };
  return formBindingData.createFormBindingData(data);
}

export default class EntryFormAbility extends FormExtensionAbility {
  onAddForm(want: Want): formBindingData.FormBindingData {
    hilog.info(0x0000, 'FormAbility', 'onAddForm');
    return buildFormData();
  }

  onUpdateForm(formId: string): void {
    formProvider.updateForm(formId, buildFormData()).catch((): void => {
      hilog.error(0x0000, 'FormAbility', 'updateForm failed');
    });
  }

  onRemoveForm(formId: string): void {
    hilog.info(0x0000, 'FormAbility', 'onRemoveForm %{public}s', formId);
  }
}
