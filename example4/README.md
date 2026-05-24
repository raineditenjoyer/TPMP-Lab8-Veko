## example4 — `MapKit` и координаты (1.4)

На карте включено **`showsUserLocation`**, долгое нажатие ставит пользовательский **PIN** и печатает **широту/долготу** (как в методичке: карта как инструмент ввода места).

### `Info.plist`

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Отображение «синей точки» текущего положения.</string>
```

### Фреймворки

Подключите **MapKit**, **CoreLocation**.

### Совет

Подпись симулятора: **Features → Location → Custom…** задайте координаты.
