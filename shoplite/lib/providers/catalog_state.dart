// Лаборатори 4 — Бонус B1. Каталогийн дэлгэцийн төлөв.
//
// sealed class — бүх дэд класс энэ файлд байх ёстой тул `switch` хийхэд
// Dart хөрвүүлэгч бүх тохиолдлыг хамарсан эсэхийг (exhaustive) шалгана.

import '../models/product.dart';

sealed class CatalogState {
  const CatalogState();
}

/// Эхний хуудас ачаалагдаж байна (бараа хараахан алга).
class CatalogLoading extends CatalogState {
  const CatalogLoading();
}

/// Бараа бэлэн.
class CatalogLoaded extends CatalogState {
  const CatalogLoaded(this.products, {required this.hasMore});

  final List<Product> products;
  final bool hasMore;
}

/// Эхний хуудас ачаалахад алдаа гарсан.
class CatalogFailed extends CatalogState {
  const CatalogFailed(this.message);

  final String message;
}

/// Хүсэлт амжилттай ч бараа олдсонгүй (жишээ нь хайлт "zzzz").
class CatalogEmpty extends CatalogState {
  const CatalogEmpty();
}
