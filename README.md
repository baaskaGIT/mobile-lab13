# ShopLite — Мобайл апп хөгжүүлэлт (Flutter)

**Нэр:** Ч.Баасанбат  
**Оюутны код:** 23B1NUM0133

Энэ репозиторид 6 долоо хоногийн турш бүх лабораторийн кодоо хадгална.

```
├── README.md          ← энэ файл (доорх хэсгүүдийг бөглөнө)
├── screenshots/       ← дэлгэцийн зураг
├── lab1_dart/         ← Лаборатори 1: Dart дасгал
└── shoplite/          ← Лаборатори 1-д `flutter create`-оор үүсгэнэ
```

## Код хадгалах (лаборатори бүрийн төгсгөлд)

```bash
git add .
git commit -m "Lab 1: Dart модель, shoplite апп"
git push
git tag v0.1            # Лаб 1 → v0.1, Лаб 2 → v0.2, ...
git push origin v0.1
```

Push хийсний дараа GitHub дээрх **Actions** табаас автомат тестийн үр дүнг (ногоон ✓ / улаан ✗) харна.
`lab1_dart/test/` болон `.github/` хавтасны файлуудыг **өөрчлөхгүй**.

---

## Лаборатори 1

![flutter doctor](screenshots/flutter_doctor.png)
![shoplite](screenshots/shoplite.png)

### lab1_dart

- `dart test test/lab1_test.dart`: 25 / 25
- Бонус B1 (`dart test test/bonus_test.dart`): хийсэн
- Бонус B2 (AppBar дээрх сагсны Badge): хийсэн

### D2. Төслийн бүтэц

1. `lib/main.dart`-д ямар классууд байна? Аль нь StatelessWidget, аль нь StatefulWidget вэ?
   > `flutter create`-ийн үүсгэсэн анхны кодод `MyApp` (StatelessWidget), `MyHomePage` (StatefulWidget), түүний төлөвийг хадгалдаг `_MyHomePageState` (State) гэсэн 3 класс байсан. Би тэдгээрийг `ShopLiteApp` (StatelessWidget), `CartPage` (StatefulWidget), `_CartPageState` (State) болгож нэрлэсэн. `_count` хувьсагч `_CartPageState` дотор хадгалагдаж, `setState()` дуудахад дэлгэц дахин зурагдана.
2. `pubspec.yaml`-д ямар сангууд байна?
   > `dependencies`: `flutter` (Flutter SDK), `cupertino_icons` (iOS загварын дүрс). `dev_dependencies`: `flutter_test` (widget тест бичих), `flutter_lints` (кодын хэв маягийн шалгалт). Мөн `environment: sdk` хэсэгт Dart-ийн хувилбар заагдсан.
3. `android/` хавтас юунд хэрэгтэй вэ? Та ихэвчлэн аль хавтсанд код бичих вэ?
   > `android/` нь Android-д зориулсан native төсөл: Gradle тохиргоо, `AndroidManifest.xml` (аппын нэр, зөвшөөрөл), `MainActivity`, дүрс зэрэг байна. Flutter APK бүтээхдээ үүнийг ашигладаг. Хаа нэгтээ native тохиргоо (зөвшөөрөл, applicationId, minSdk) өөрчлөх үед л засна. Би кодоо ихэвчлэн `lib/` хавтсанд, тестээ `test/` хавтсанд бичнэ.

### D4. Hot reload ба hot restart

Туршихын өмнө тоолуурыг 3 болгосон.

| Өөрчлөлт | Hot reload (r) | Hot restart (R) |
|---|---|---|
| AppBar-ийн гарчгийг өөрчлөх | Гарчиг шууд солигдсон, тоолуур 3 хэвээр | Гарчиг солигдсон, тоолуур 0 болсон |
| seed өнгийг солих | Өнгө солигдсон, тоолуур 3 хэвээр | Өнгө солигдсон, тоолуур 0 болсон |
| `int _count = 0;` → `= 5` | Юу ч өөрчлөгдөөгүй, тоолуур 3 хэвээр | Тоолуур 5-аас эхэлсэн |
| `main()` дотор `print('start');` нэмэх | Терминалд юу ч хэвлэгдээгүй | Терминалд `start` хэвлэгдэж, тоолуур 0 болсон |

**Дүгнэлт:** аль тохиолдолд тоолуурын утга (state) хадгалагдсан бэ? Яагаад?
> Hot reload-ийн бүх тохиолдолд state (3) хадгалагдсан. Hot reload нь өөрчлөгдсөн кодыг ажиллаж буй Dart VM-д оруулаад `build()` методуудыг дахин дууддаг, харин байгаа `State` объектуудыг устгадаггүй. Тиймээс `_count`-ийн анхны утгыг өөрчлөх (field initializer) болон `main()`-ийг өөрчлөх нь reload-оор нөлөөлдөггүй: тэдгээр нь зөвхөн апп эхлэх үед нэг удаа ажилладаг. Hot restart нь аппыг `main()`-аас эхлүүлж, бүх state-ийг устгаад шинээр үүсгэдэг тул тоолуур анхны утгаараа (0 эсвэл 5) эхэлж, `print('start')` ажилласан.

---

## Лаборатори 2

![каталог](screenshots/lab2_catalog.png)
![өргөн дэлгэц](screenshots/lab2_wide.png)
![харанхуй горим](screenshots/lab2_dark.png)

- `flutter test test/lab2_test.dart`: 25 / 25
- Бонус: хийсэн (2 — каталогийн AppBar дээр PopupMenuButton-оор үнэ өсөх / буурах, үнэлгээгээр эрэмбэлэх)

### D6. Туршилт

1. **IndexedStack:** Каталогт хайлт бичээд өөр таб руу шилжээд буцахад юу болсон бэ? `body: [ … ][_index]` болгоход юу өөрчлөгдсөн бэ? Яагаад?
   > `IndexedStack`-тэй үед хайлтын текст болон шүүлтийн үр дүн хэвээр хадгалагдсан. `[ … ][_index]` болгоход өөр таб руу шилжээд буцахад хайлт хоосорч, бүх бараа дахин харагдсан. `IndexedStack` нь 4 дэлгэцийг бүгдийг нь модонд байлгаад зөвхөн нэгийг нь харуулдаг тул `_CatalogScreenState` устдаггүй. Харин `[ … ][_index]` нь зөвхөн сонгосон нэг дэлгэцийг модонд оруулдаг тул таб солиход каталог модноос гарч, State нь устаад буцаж ирэхэд шинээр (`_query = ''`) үүсдэг.
2. **Unbounded:** `GridView`-ийн гаднах `Expanded`-ийг авахад гарсан алдааны эхний мөр. Яагаад ийм алдаа гарав?
   > `Vertical viewport was given unbounded height.` Column нь хүүхдүүддээ босоо чиглэлд хязгааргүй (unbounded) өндөр өгдөг. GridView нь гүйлгэдэг (scroll) виджет тул өөрөө аль болох их зай эзлэхийг хүсдэг, хязгааргүй өндөр дотор хэмжээгээ тодорхойлж чадахгүй тул алдаа гарна. `Expanded` нь "Column-д үлдсэн зайг бүгдийг нь ав" гэж тодорхой өндөр өгдөг тул алдаа арилна.
3. **childAspectRatio:** 0.62 → 1.0 болгоход картад юу болсон бэ?
   > `childAspectRatio` = өргөн / өндөр. 0.62 үед карт өндөр (босоо тэгш өнцөгт), 1.0 үед карт дөрвөлжин болж намссан. Доод хэсэг (нэр, од, үнэ) өндрөө хадгалдаг тул зургийн хэсэг (`Expanded`) багасч, зураг жижгэрсэн.

### Асуулт

1. Таны бичсэн виджетүүдээс аль нь StatelessWidget, аль нь StatefulWidget вэ? Яагаад?
   > StatelessWidget: `RatingStars`, `PriceTag`, `ProductCard`, `ProfileScreen`, `HomeScreen`, `CartScreen`. Эдгээр нь зөвхөн гаднаас ирсэн утгыг (product, rating, darkMode) харуулдаг, өөрсдөө өөрчлөгддөг өгөгдөл хадгалдаггүй. StatefulWidget: `CatalogScreen` (`_query`, `_category`, `_sort` хэрэглэгч бичих, дарахад өөрчлөгдөнө), `HomeShell` (сонгосон таб `_index`), `ShopLiteApp` (`_themeMode`). Эдгээрт утга өөрчлөгдөхөд `setState()` дуудаж дэлгэцийг дахин зурдаг.
2. Харанхуй горимын төлөв аль виджетэд хадгалагдаж, `ProfileScreen` хүртэл яаж дамжиж байна вэ? Энэ аргын сул тал юу вэ?
   > Төлөв `ShopLiteApp`-ийн `_ShopLiteAppState` дотор `_themeMode` хувьсагчид хадгалагдана (lifting state up). `ShopLiteApp` → `HomeShell` → `ProfileScreen` гэж `darkMode` утга болон `onDarkModeChanged` callback-ийг constructor-ийн параметрээр дамжуулдаг. Switch дарахад callback дуудагдаж, `ShopLiteApp` дотор `setState` хийгдээд `MaterialApp`-ийн `themeMode` солигдоно. Сул тал: дунд байгаа `HomeShell` өөрөө ашигладаггүй утгыг зөвхөн дамжуулахын тулд авах ёстой болдог (prop drilling). Мод гүн болох тусам параметр олширч, засвар хийхэд хүндрэлтэй болно. Үүнийг 3-р лабд Provider-оор шийднэ.

---

## Лаборатори 3

![detail](screenshots/detail.png)
![cart](screenshots/cart.png)

- `flutter test test/lab3_test.dart`: 25 / 25
- `flutter test test/lab2_test.dart`: 25 / 25
- Бонус: B1 (сагс хоослох dialog) хийсэн · B2 (Буцаах) хийсэн

### Асуултууд

1. Таны кодонд `context.push` ба `context.go` хаана байна? Яагаад тэр газар нь тэрийг сонгосон бэ?
   > `context.push`: `catalog_screen.dart:38` (каталог → `/product/:id`), `home_screen.dart:64` (нүүрний карт → дэлгэрэнгүй), `favorites_screen.dart:40` (дуртай → дэлгэрэнгүй), `profile_screen.dart:31` (профайл → `/favorites`). Эдгээр нь бүгд "үзээд буцах" дэлгэц тул `push` ашигласан: шинэ дэлгэц стекийн дээр нэмэгдэж, back дарахад өмнөх дэлгэц (хайлт, scroll-той нь) хэвээр гарч ирнэ. `go`-тэй адил ажилладаг газар нь табууд: `home_shell.dart:24`-ийн `navigationShell.goBranch(i)` нь стекийг нэмэхгүйгээр байршлыг шууд `/catalog`, `/cart` гэх мэтээр солино — таб солиход back-аар өмнөх таб руу буцах шаардлагагүй. Лаб 4-т нэвтэрсний дараа `context.go('/')` ашиглана, учир нь нэвтрэх дэлгэц рүү back-аар буцах ёсгүй (стекийг бүхэлд нь солино).
2. `MultiProvider`-ийг яагаад `MaterialApp.router`-оос дээр байрлуулсан бэ?
   > Provider нь зөвхөн өөрөөсөө **доош** байгаа виджетүүдэд л харагддаг. `MaterialApp.router` дотор router-ийн бүх дэлгэц (табууд, `/product/:id`, `/favorites`) үүсдэг тул provider-ууд бүгдээс дээр байх ёстой. Ингэснээр аль ч дэлгэц `context.watch<CartProvider>()` хийхэд нэг л сагсыг олно. Хэрэв доор нь (жишээ нь нэг дэлгэц дотор) байвал бусад дэлгэц `ProviderNotFoundException` ("Could not find the correct Provider") алдаа өгнө, эсвэл дэлгэц бүр өөр өөр сагстай болно. Мөн `Consumer<SettingsProvider>` нь `MaterialApp.router`-ийн `themeMode`-ийг өөрчлөх ёстой тул SettingsProvider нь MaterialApp-аас заавал дээр байна.
3. `context.watch`, `context.read`, `context.select`-ийг ашигласан нэг нэг жишээ (файл, мөр):
   > - `watch`: `cart_screen.dart:16` — `final cart = context.watch<CartProvider>();` build()-ийн эхэнд; сагсны аль ч өөрчлөлтөд жагсаалт, нийт дүн дахин зурагдана.
   > - `read`: `cart_screen.dart:138` — `onPressed: () => context.read<CartProvider>().decrease(product.id)`; товч дарах callback дотор зөвхөн арга дуудна, сонсох шаардлагагүй.
   > - `select`: `home_shell.dart:18` — `context.select<CartProvider, int>((c) => c.totalQuantity)`; HomeShell бүх табыг агуулдаг том виджет тул зөвхөн Badge-ийн тоо өөрчлөгдөхөд л rebuild хийнэ (жишээ нь үнэ, бусад талбар өөрчлөгдөхөд биш). Мөн `product_detail_screen.dart:34` дээр зүрхний төлөвийг `select`-ээр уншсан.

### F1. Туршилт

| Үйлдэл | Юу болсон бэ? Яагаад? |
|---|---|
| Каталогт хайлт бичээд Сагс таб руу шилжиж, буцаж Каталог руу | Хайлтын текст, шүүлтийн үр дүн, scroll хэвээр үлдсэн. `StatefulShellRoute.indexedStack` таб бүрт тусдаа Navigator үүсгэж, бүгдийг нь IndexedStack-д байлгадаг тул `_CatalogScreenState` устдаггүй. |
| Каталог → бараа → Android back товч | Дэлгэрэнгүй дэлгэц хаагдаж, каталог (хайлт, scroll-той нь) буцаж гарсан. `context.push` нь дэлгэрэнгүйг стекийн дээр нэмсэн тул back нь зөвхөн дээд дэлгэцийг pop хийнэ. Дэлгэрэнгүй дэлгэц shell-ийн гадна тул NavigationBar-гүй харагдсан. |
| Дэлгэрэнгүйд "Сагсанд нэмэх" 3 удаа → NavigationBar-ийн Badge | Товч бүрт "Сагсанд нэмэгдлээ" SnackBar гарч, товчны текст "Сагсанд нэмэх (3)" болсон; буцаж гарахад Сагс табын Badge 3 болсон. `CartProvider.add` → `notifyListeners()` дуудахад watch/select хийсэн бүх виджет (HomeShell-ийн Badge, CartScreen, дэлгэрэнгүйн товч) зэрэг шинэчлэгддэг. |
| Харанхуй горим асаагаад hot restart (R) | Hot restart хийхэд харанхуй горим унтарч, гэрэл горимд буцсан (сагс, дуртай бараа ч хоосорсон). Provider-ууд зөвхөн санах ойд (RAM) хадгалдаг; restart нь `main()`-аас эхэлж бүх provider-ийг шинээр үүсгэдэг тул `_themeMode = ThemeMode.light` анхны утгаа авна. Лаб 5-д локал хадгалалтаар шийднэ. |

---

## Лаборатори 4

![catalog](screenshots/lab4_catalog.png)
![login](screenshots/lab4_login.png)

- `flutter test test/lab4_test.dart`: 25 / 25
- Бонус: B1 (sealed төлөв — `lib/providers/catalog_state.dart`) хийсэн · B2 (skeleton — `lib/widgets/skeleton_grid.dart`) хийсэн
- `AndroidManifest.xml`-д `INTERNET` зөвшөөрөл нэмсэн, `http` сан нэмсэн, `lab2_test.dart`, `lab3_test.dart` устгасан

### D9. Сүлжээгүй туршилт

| Нөхцөл | Юу харагдсан бэ? |
|---|---|
| Airplane mode асаагаад каталогийг доош татах (refresh) | Жагсаалт арилж, үүлэн дүрс, "Интернэт холболтоо шалгана уу." мессеж ба "Дахин оролдох" товч гарсан. `_send` нь `http.ClientException`-ийг барьж `ApiException` болгосон, `refresh()` нь `_error`-д бичиж бараагаа цэвэрлэсэн. |
| Airplane mode асаалттай байхад шинэ бараа нээх | Дэлгэрэнгүй дэлгэц эхлээд spinner, дараа нь "Интернэт холболтоо шалгана уу." ба "Дахин оролдох" товч харуулсан (`ApiException(:final message)` case). Апп унаагүй. |
| Airplane mode унтраагаад "Дахин оролдох" дарах | Эхлээд саарал skeleton картууд анивчиж, дараа нь эхний 20 бараа ачаалагдсан. |
| Хайлтад "zzzz" гэж бичих | 0.4 сек хүлээгээд "Бараа олдсонгүй" гэсэн текст гарсан (сервер `products: []`, `total: 0` буцаасан → `CatalogEmpty`). |

### Асуулт

1. `ApiClient._send()` ямар 3 төрлийн алдааг `ApiException` болгодог вэ? Аль нь `statusCode`-тэй вэ?
   > (1) `TimeoutException`: сервер `timeout` (10 сек) дотор хариу өгөөгүй → "Сервер хариу өгсөнгүй...". (2) `http.ClientException`: интернэт байхгүй, DNS олдохгүй гэх мэт сүлжээний алдаа → "Интернэт холболтоо шалгана уу.". (3) Сервер хариу өгсөн ч status code 200–299 биш (400, 401, 404, 500...) → серверийн `message` эсвэл "Алдаа гарлаа (код)". Зөвхөн 3 дахь нь `statusCode`-тэй, учир нь эхний хоёрт серверээс хариу огт ирээгүй.
2. `HomeScreen`-д Future-ийг яагаад `build()` биш `initState()`-д үүсгэсэн бэ?
   > `build()` олон дахин дуудагддаг (theme солих, provider өөрчлөгдөх, дэлгэц эргүүлэх). Future-ийг тэнд үүсгэвэл rebuild бүрт шинэ HTTP хүсэлт явж, `FutureBuilder` шинэ Future авах бүрт spinner руу буцна. `initState()` нь State үүсэхэд ганц удаа ажилладаг тул хүсэлт нэг л удаа явна. Дахин ачаалахыг хүсвэл "Дахин оролдох" дээр `setState(() => _featured = _load())` гэж шинэ Future онооно.
3. `loadMore()`-ийн эхний мөрийн шалгалтыг хасвал юу болох вэ?
   > Scroll хийх бүрт `_onScroll` олон удаа дуудагдана. Шалгалтгүй бол өмнөх хүсэлт дуусаагүй байхад ижил `skip`-тэй хэд хэдэн хүсэлт явж, нэг хуудас давхар нэмэгдэнэ (тест 5.3: 2 хүсэлт явж 60 бараа болно). Мөн `hasMore == false` үед ч хоосон хүсэлт явж, алдаатай үед зогсолтгүй давтагдана.
4. Debounce-гүй бол хайлтад "iphone" гэж бичихэд хэдэн хүсэлт илгээгдэх вэ? Debounce-тэй үед?
   > Debounce-гүй: үсэг бүрт `onChanged` дуудагдах тул 6 хүсэлт (i, ip, iph, ipho, iphon, iphone). Debounce-тэй: үсэг бүр өмнөх `Timer`-ийг цуцалж шинээр 400 мс тоолж эхэлдэг тул бичиж дуусаад 400 мс өнгөрөхөд ганц хүсэлт ("iphone") явна.
5. Release APK-д `INTERNET` зөвшөөрөл яагаад хэрэгтэй вэ?
   > Android апп сүлжээнд гарахын тулд manifest-д `android.permission.INTERNET` зарласан байх ёстой. Flutter debug горимд (`src/debug/AndroidManifest.xml`) hot reload-д зориулж энэ зөвшөөрлийг автоматаар нэмдэг тул `flutter run` дээр ажиллана. Release APK зөвхөн `src/main/AndroidManifest.xml`-ийг ашигладаг тул тэнд нэмээгүй бол бүх хүсэлт `SocketException` болж, апп "Интернэт холболтоо шалгана уу." гэж харуулна.

---

## Лаборатори 5

![checkout](screenshots/checkout.png)
![orders](screenshots/orders.png)

- `flutter test test/lab5_test.dart`: 25 / 25
- `flutter test test/lab4_test.dart`: 25 / 25
- Бонус: B1 (migration v2 — `orders.note`) хийсэн · B2 (сагс хадгалах) хийсэн

### D6. Апп бүрэн хаагаад нээхэд

| Өгөгдөл | Хадгалагдсан уу? | Хаана / яагаад |
|---|---|---|
| Харанхуй горим | Тийм | `shared_preferences`, түлхүүр `theme_mode` = `'dark'`. `SettingsProvider`-ийн constructor уншиж enum болгоно. |
| Дуртай бараа | Тийм | `shared_preferences`, түлхүүр `favorites`. Бараа бүр `Product.toJson()` → JSON текст тул сүлжээгүй үед ч харагдана. |
| Нэвтрэлт | Тийм (токен хүчинтэй бол) | Токен `flutter_secure_storage`-д. Апп нээгдэхэд `restore()` токеноор `/auth/me` дуудаж хэрэглэгчийг сэргээнэ. Токен 60 минут хүчинтэй; 401 ирвэл устгаж, дахин нэвтрэхийг шаардана. |
| Сагс | Тийм (Бонус B2) | `shared_preferences`, түлхүүр `cart`: мөр бүр `{product, quantity}` JSON. Бонусгүй бол зөвхөн санах ойд байх тул хоосорно. |
| Захиалгын түүх (цуцалсан төлөв) | Тийм | SQLite `shoplite.db`: `orders`, `order_items` хүснэгт. Цуцлахад `orders.status = 'cancelled'` болж шинэчлэгдэнэ. |

### Асуултууд

1. Токеныг яагаад shared_preferences-д биш secure storage-д хадгалсан бэ?
   > `shared_preferences` нь шифрлээгүй энгийн файл тул root хийсэн утас эсвэл нөөц хуулбараас уншиж болно. Токентой хүн нууц үггүйгээр миний нэрээр хүсэлт илгээж чадна. `flutter_secure_storage` нь Android Keystore / iOS Keychain-ийн түлхүүрээр шифрлэж хадгалдаг.
2. `OrderDao.insert` яагаад transaction ашигладаг вэ?
   > Нэг захиалга `orders`-д 1 мөр, `order_items`-д хэд хэдэн мөр бичдэг. Transaction нь "бүгд эсвэл юу ч үгүй": дундуур нь алдаа гарвал бүгд буцаагдаж (rollback), бараагүй хагас захиалга үлдэхгүй. Дотор нь зөвхөн `txn` ашиглана, `_db` ашиглавал transaction дуусахыг хүлээж гацна.
3. `where: 'id = ?', whereArgs: [id]` нь `'id = $id'`-ээс юугаараа дээр вэ?
   > `?`-ийн утга SQL кодоос тусдаа дамждаг тул хэрэглэгчийн оруулсан текст хэзээ ч SQL команд болж ажиллахгүй (SQL injection-оос хамгаална). Мөн хашилт `'` зэрэг тэмдэгтийг өөрөө зөв боловсруулна.
4. Хэрэглэгчийн утсанд апп аль хэдийн суусан байхад `orders` хүснэгтэд багана нэмэх шаардлага гарвал юу хийх вэ?
   > `onCreate` зөвхөн сан анх үүсэхэд ажилладаг тул migration бичнэ: `_dbVersion`-ийг 1 → 2 болгож, `onUpgrade`-д `if (oldVersion < 2) ALTER TABLE orders ADD COLUMN note TEXT` ажиллуулна. Хуучин захиалгууд устахгүй, `note` нь `NULL` болно. Шинэ суулгалтад зориулж `onCreate`-д мөн нэмнэ (Бонус B1).

### Бонус B2. Хуучирсан үнэ

Сагсанд барааны хадгалсан үеийн хуулбар (үнэ, нөөцтэй нь) үлддэг тул хэдэн өдрийн дараа нээхэд үнэ хуучирсан байж болно. Одоогийн хувилбар хадгалсан үнийг шууд ашигладаг. Бодит дэлгүүрт апп нээгдэх эсвэл захиалахын өмнө бараа бүрийг `/products/:id`-аас дахин авч, үнэ, нөөцийг шинэчлээд өөрчлөгдсөн бол хэрэглэгчид мэдэгдэх ёстой; эцсийн үнийг сервер тооцно.
