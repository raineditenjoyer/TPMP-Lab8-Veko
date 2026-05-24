## example3 — `Core Location` (1.3)

Кнопка **«получить местоположение разово»**, через `requestLocation()`.

### `Info.plist`

Добавьте строковые ключи описания доступа (**обязательно**):

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Приложению нужны координаты для учебной демонстрации.</string>
```

### Способность

Подключите **CoreLocation** в таргете: *General → Frameworks*.

### Xcode

Не забудьте **SceneDelegate**, как в `example1`.
