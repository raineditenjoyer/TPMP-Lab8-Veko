## example5 — Core Data + MapKit (логика п. 1.5, **Swift**)

В методичке пример **1.5** на **Objective‑C**; здесь — **эквивалент на Swift**: программная модель Core Data (сущность **`RouteRecord`**: `cityFrom`, `cityTo`, `company`, `price`), стартовый **seed** маршрутов, **карта** с долгим нажатием → **обратное геокодирование** подставляет город в поле **«Откуда»** или **«Куда»** (переключатель сегмента), кнопка **«Найти»** делает `NSFetchRequest`.

### Фреймворки

**CoreData**, **MapKit**, **CoreLocation**.

### `Info.plist`

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Карта и выбор города на карте.</string>
```

### Примечание

Для **строгого** повторения Obj‑C из PDF перенесите логику в `.m` файлы, сохранив ту же схему данных.
