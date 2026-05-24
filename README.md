# TPMP Lab 8 — Veko Yaroslav

## Description

Лабораторная работа **№8** (ТПМП): ** plist / UserDefaults**, **Core Location**, **MapKit**, **Core Data**, прогноз погоды. Репозиторий оформлен по веткам из методички «ЛабРабота8-ТПМП-2024-2025».

**Самостоятельная часть**

- **Задание 2.1**, **вариант 1:** приложение **«Библиотека»** (коллекция + детали + авторизация с `NSUserDefaults` + данные из plist, **локализация ru / en / be**).  
- **Задание 2.2**, **вариант 1:** бронирование рейсов на **маршрутных автобусах Гродненской области**: **MapKit**, **Core Location**, **Core Data** (SQLite через Core Data), список через **UITableView**, погода через **OpenWeather** (нужен свой API key в `Info.plist` или в коде по README).

Исходники — для переноса в проекты **Xcode** на **macOS**.

## Installation

Создайте **iOS App** (Swift), подключите нужные фреймворки (**MapKit**, **CoreLocation**, **CoreData**), скопируйте файлы из каталога ветки, укажите **разрешения геолокации** и **HTTP** в `Info.plist` (см. README в каждом каталоге).

## Usage

Переключите ветку и откройте `README.md` в **example1 … example7**, **task2-1**, **task2-2**.

## Authors

**Veko Yaroslav** — vekoyarik@gmail.com — [@raineditenjoyer](https://github.com/raineditenjoyer)

## Links and Additional Notes

- Отчёт: [docs/report.md](docs/report.md)  
- Структура README: [makeareadme.com](https://www.makeareadme.com)  
- GitHub: [TPMP-Lab8-Veko](https://github.com/raineditenjoyer/TPMP-Lab8-Veko)  
- Core Location: https://developer.apple.com/documentation/corelocation/  
- MapKit: https://developer.apple.com/documentation/mapkit/

### Ветки

| Ветка | Каталог |
|--------|---------|
| `main` | README + `docs/` |
| `example-task1` | `example1` — plist (пример 1.1) |
| `example-task2` | `example2` — UserDefaults авторизация (1.2) |
| `example-task3` | `example3` — геолокация (1.3) |
| `example-task4` | `example4` — карта + координаты (1.4) |
| `example-task5` | `example5` — карта + Core Data бронирование (**Swift**, логика как в 1.5) |
| `example-task6` | `example6` — студенты Core Data + Table View (1.6) |
| `example-task7` | `example7` — прогноз JSON / OpenWeather (1.7) |
| `feature-task2-1` | `task2-1` — задание 2.1 вариант 1 |
| `feature-task2-2` | `task2-2` — задание 2.2 вариант 1 |
