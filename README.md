# Рецепти – Лабораториска вежба 2

**Број на индекс:** 233238

Flutter апликација за прикажување рецепти со користење на [TheMealDB API](https://www.themealdb.com/api.php).

## Функционалности

- **Категории** – листа од картички со име, слика и краток опис, со пребарување
- **Јадења по категорија** – grid приказ со слика и име, со пребарување преку `search.php` (филтрирано на избраната категорија)
- **Детален рецепт** – слика, име, категорија, потекло, состојки со мерки, инструкции и YouTube линк (ако постои)
- **Рецепт на денот** – копче во AppBar што прикажува рандом рецепт

## Користени endpoints

| Функционалност | Endpoint |
|---|---|
| Категории | `categories.php` |
| Јадења по категорија | `filter.php?c={category}` |
| Пребарување јадења | `search.php?s={query}` |
| Детален рецепт | `lookup.php?i={id}` |
| Рандом рецепт | `random.php` |

## Структура на проектот

```
lib/
├── main.dart
├── models/
│   ├── category.dart
│   ├── meal.dart
│   └── meal_detail.dart
├── services/
│   └── api_service.dart
├── screens/
│   ├── categories_screen.dart
│   ├── meals_screen.dart
│   └── meal_detail_screen.dart
└── widgets/
    ├── category_card.dart
    └── meal_grid_item.dart
```

## Пакети

- `http` – HTTP барања до API-то
- `url_launcher` – отворање на YouTube линкот

## Стартување

```bash
flutter pub get
flutter run -d chrome
```

## Screenshots

| Категории | Пребарување категории | Јадења |
|---|---|---|
| <img src="screenshots/categories.png" width="250"> | <img src="screenshots/categories_search.png" width="250"> | <img src="screenshots/meals.png" width="250"> |

| Пребарување јадења | Детален рецепт | Рецепт на денот |
|---|---|---|
| <img src="screenshots/meals_search.png" width="250"> | <img src="screenshots/meal_detail.png" width="250"> | <img src="screenshots/random_meal.png" width="250"> |
