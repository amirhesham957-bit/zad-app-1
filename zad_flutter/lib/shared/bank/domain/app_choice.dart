/// The apps worth suggesting for Zad to read (item 60), besides the banks and
/// the SMS apps that are always read. Only the ones installed are shown.
///
/// Android tells the app whether these are installed only because each is
/// declared under `<queries>` in the manifest (a test holds the two lists
/// together); no `QUERY_ALL_PACKAGES`. Any other app that posts a notification
/// is offered too, from what the listener saw.
library;

/// Delivery, food, shops and government services.
const List<String> kSuggestedReadApps = <String>[
  // government
  'sa.gov.moi',
  // food and delivery
  'com.hungerstation.android.web',
  'net.jahez',
  'com.talabat',
  'com.mrsool',
  'com.careem.acma',
  'com.elmenus.app',
  'com.inovel.app.yemeksepeti',
  'com.getir',
  // shops
  'com.noon.buyerapp',
  'com.amazon.mShop.android.shopping',
  'com.zzkko',
  'com.einnovation.temu',
  'com.alibaba.aliexpresshd',
  'com.jumia.android',
  'com.namshi.android',
  'trendyol.com',
];
