## example1 — Сохранение настроек в plist (методичка 1.1)

Минимальное демо: словарь **читается и пишется** в файл `preferences.plist` в **Documents**.

### Интеграция в Xcode

1. Создайте **iOS App** (Swift), скопируйте `*.swift`.
2. **Info.plist** — добавьте **Application Scene Manifest** или используйте готовый шаблон с `SceneDelegate` и укажите имя делегата сцен.
3. **Application Scene Manifest** → `UISceneDelegateClassName` = `$(PRODUCT_MODULE_NAME).SceneDelegate`.

### Идея

`NSDictionary(contentsOf:)` и `write(to:atomically:)` — простой ключ–значение без `UserDefaults`; при необходимости замените на **Codable → PropertyListEncoder**.
