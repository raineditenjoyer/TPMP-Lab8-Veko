## task2-1 — «Библиотека», **вариант 1** (2.1)

**MVC:** каталог книг загружается из **`Books.plist`** (бандл), подписи — через **`Localizable.strings`** для **английского, русского и беларускага**. После авторизации (**`NSUserDefaults`**) показывается **`UICollectionView`** с символами SF Symbols; по нажатию — экран сведений.

### Xcode

1. Добавьте в таргет **Localizations**: English (Base), Russian, Belarusian (`be`). Перетащите папки `en.lproj`, `ru.lproj`, `be.lproj`.
2. Скопируйте **`Books.plist`** в таргет (галочка *Target Membership*).
3. **Scene/AppDelegate** — как в `example1`.

### Демон‑учётные записи

Первый вход — вкладка **«Регистрация»** в сегменте; логины и пароли пишутся в `UserDefaults` (демо без Keychain).

### Замечание по «обложке»

Вместо `UIImage(named:)` используются **SF Symbols**, чтобы проект собирался без PNG.
