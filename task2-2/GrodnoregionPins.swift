import Foundation
import MapKit

/// Учебная выборка пунктов из **Гродненской области** (координаты округлённые для демокарты).
final class RegionalCityPin: NSObject, MKAnnotation {

    let slug: String
    /// Для запроса OpenWeather: русское название как в сидах поездок.
    let openWeatherRussianName: String
    let coordinate: CLLocationCoordinate2D

    var title: String? {
        NSLocalizedString("city_\(slug)_map", comment: "")
    }

    init(slug: String, coord: CLLocationCoordinate2D, openWeatherRussianName: String) {
        self.slug = slug
        self.coordinate = coord
        self.openWeatherRussianName = openWeatherRussianName
        super.init()
    }

    static var allPins: [RegionalCityPin] {
        let raw: [(String, String, Double, Double)] = [
            ("grodno", "Гродно", 53.6688, 23.8313),
            ("lida", "Лида", 53.8923, 25.2964),
            ("slonim", "Слоним", 53.0869, 25.3193),
            ("volkovysk", "Волковыск", 53.1514, 24.0674),
            ("smorgon", "Сморгонь", 54.4799, 26.3897),
            ("skidel", "Скидель", 53.5906, 24.2468),
            ("berezovka", "Берестовица", 53.5392, 24.0264),
            ("shmiany", "Ошмяны", 54.4166, 25.9432),
            ("zv", "Зельва", 53.1524, 24.8174),
            ("mast", "Мосты", 53.3914, 24.5285),
            ("tschuchyn", "Щучин", 53.6014, 24.7433),
            ("yvje", "Ивье", 53.9314, 25.7644)
        ]
        return raw.map {
            RegionalCityPin(
                slug: $0.0,
                coord: CLLocationCoordinate2D(latitude: $0.2, longitude: $0.3),
                openWeatherRussianName: $0.1
            )
        }
    }
}
