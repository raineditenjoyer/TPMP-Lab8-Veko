import UIKit
import MapKit
import CoreData

final class RegionalBusDashboardViewController: UIViewController, MKMapViewDelegate, UITableViewDataSource {

    private let stack: BusCoreStack
    private let weather = WeatherAPIService()
    private let map = MKMapView()
    private let hint = UILabel()
    private let weatherLabel = UILabel()
    private let table = UITableView()

    private var rows: [NSManagedObject] = []
    private var selectedPin: RegionalCityPin?

    init(stack: BusCoreStack) {
        self.stack = stack
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:)") }

    override func loadView() {
        view = UIView()
        view.backgroundColor = .systemBackground
        title = NSLocalizedString("task22_title", comment: "")

        map.translatesAutoresizingMaskIntoConstraints = false
        map.delegate = self
        map.showsUserLocation = false
        map.addAnnotations(RegionalCityPin.allPins)
        map.showAnnotations(RegionalCityPin.allPins, animated: false)

        hint.font = .preferredFont(forTextStyle: .footnote)
        hint.numberOfLines = 0
        hint.translatesAutoresizingMaskIntoConstraints = false
        hint.text = NSLocalizedString("task22_pick_city", comment: "")

        weatherLabel.numberOfLines = 0
        weatherLabel.font = .preferredFont(forTextStyle: .body)
        weatherLabel.translatesAutoresizingMaskIntoConstraints = false
        weatherLabel.textAlignment = .center
        weatherLabel.text = NSLocalizedString("weather_placeholder", comment: "")

        table.translatesAutoresizingMaskIntoConstraints = false
        table.register(UITableViewCell.self, forCellReuseIdentifier: "bus")
        table.dataSource = self

        view.addSubview(map)
        view.addSubview(hint)
        view.addSubview(table)
        view.addSubview(weatherLabel)

        NSLayoutConstraint.activate([
            map.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            map.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            map.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            map.heightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.heightAnchor, multiplier: 0.42),

            hint.topAnchor.constraint(equalTo: map.bottomAnchor, constant: 10),
            hint.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            hint.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            table.topAnchor.constraint(equalTo: hint.bottomAnchor, constant: 8),
            table.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            table.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            table.bottomAnchor.constraint(equalTo: weatherLabel.topAnchor, constant: -8),

            weatherLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            weatherLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            weatherLabel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10)
        ])
    }

    func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
        guard let pin = view.annotation as? RegionalCityPin else { return }
        selectedPin = pin
        mapView.deselectAnnotation(pin, animated: true)
        reloadForSelectedCity(pin)
    }

    private func reloadForSelectedCity(_ pin: RegionalCityPin) {
        let name = pin.openWeatherRussianName
        let ctx = stack.container.viewContext
        let r = NSFetchRequest<NSManagedObject>(entityName: "BusRide")
        r.predicate = NSPredicate(format: "originRu == %@ OR destinationRu == %@", name, name)
        r.sortDescriptors = [NSSortDescriptor(key: "departureHHmm", ascending: true)]
        rows = (try? ctx.fetch(r)) ?? []
        table.reloadData()
        hint.text = String(format: NSLocalizedString("task22_selected_fmt", comment: ""), pin.title ?? name, rows.count)

        weatherLabel.text = NSLocalizedString("weather_loading", comment: "")
        weather.fetch(city: name) { [weak self] res in
            guard let self else { return }
            switch res {
            case .failure(let e):
                self.weatherLabel.text = String(format: NSLocalizedString("weather_error_fmt", comment: ""), e.localizedDescription)
            case .success(let t):
                self.weatherLabel.text = String(
                    format: NSLocalizedString("weather_ok_fmt", comment: ""),
                    t.city,
                    t.temp,
                    t.description
                )
            }
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { rows.count }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let c = tableView.dequeueReusableCell(withIdentifier: "bus", for: indexPath)
        let mo = rows[indexPath.row]
        let o = mo.value(forKey: "originRu") as? String ?? ""
        let d = mo.value(forKey: "destinationRu") as? String ?? ""
        let car = mo.value(forKey: "carrier") as? String ?? ""
        let fare = mo.value(forKey: "fare") as? Double ?? 0
        let dep = mo.value(forKey: "departureHHmm") as? String ?? ""
        c.textLabel?.numberOfLines = 0
        c.textLabel?.text = "\(o) → \(d)\n\(car) · \(String(format: "%.2f BYN", fare)) · \(dep)"
        return c
    }
}
