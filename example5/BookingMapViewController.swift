import UIKit
import MapKit
import CoreLocation
import CoreData

/// Логика раздела 1.5: карта + выбор города + поиск маршрутов в Core Data.
final class BookingMapViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    private let stack: CoreDataLessonStack
    private let map = MKMapView()
    private let activeSegment = UISegmentedControl(items: ["Откуда", "Куда"])
    private let fromField = UITextField()
    private let toField = UITextField()
    private let searchButton = UIButton(type: .system)
    private let table = UITableView()

    private var results: [NSManagedObject] = []
    private let geocoder = CLGeocoder()

    init(stack: CoreDataLessonStack) {
        self.stack = stack
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:)") }

    override func loadView() {
        view = UIView()
        view.backgroundColor = .systemBackground
        title = "Бронирование (демо)"

        map.translatesAutoresizingMaskIntoConstraints = false
        map.showsUserLocation = true
        let gr = UILongPressGestureRecognizer(target: self, action: #selector(longPress(_:)))
        map.addGestureRecognizer(gr)

        activeSegment.selectedSegmentIndex = 0
        activeSegment.translatesAutoresizingMaskIntoConstraints = false
        [fromField, toField].forEach {
            $0.borderStyle = .roundedRect
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        fromField.placeholder = "Город отправления"
        toField.placeholder = "Город назначения"

        searchButton.setTitle("Найти в Core Data", for: .normal)
        searchButton.addTarget(self, action: #selector(search), for: .touchUpInside)
        searchButton.translatesAutoresizingMaskIntoConstraints = false

        table.translatesAutoresizingMaskIntoConstraints = false
        table.dataSource = self
        table.delegate = self
        table.register(UITableViewCell.self, forCellReuseIdentifier: "c")

        let root = UIStackView(arrangedSubviews: [map, activeSegment, fromField, toField, searchButton, table])
        root.axis = .vertical
        root.spacing = 8
        root.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(root)

        NSLayoutConstraint.activate([
            root.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            root.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            root.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            root.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -8),
            map.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.32)
        ])

        let region = MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 53.6688, longitude: 23.8313), span: MKCoordinateSpan(latitudeDelta: 0.9, longitudeDelta: 0.9))
        map.setRegion(region, animated: false)
    }

    @objc private func longPress(_ g: UILongPressGestureRecognizer) {
        guard g.state == .began else { return }
        let pt = g.location(in: map)
        let coord = map.convert(pt, toCoordinateFrom: map)
        let loc = CLLocation(latitude: coord.latitude, longitude: coord.longitude)
        geocoder.cancelGeocode()
        geocoder.reverseGeocodeLocation(loc) { [weak self] marks, _ in
            guard let self else { return }
            let name = marks?.first?.locality ?? marks?.first?.name ?? String(format: "%.4f, %.4f", coord.latitude, coord.longitude)
            DispatchQueue.main.async {
                if self.activeSegment.selectedSegmentIndex == 0 {
                    self.fromField.text = name
                } else {
                    self.toField.text = name
                }
            }
        }
    }

    @objc private func search() {
        let from = (fromField.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        let to = (toField.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        let req = NSFetchRequest<NSManagedObject>(entityName: "RouteRecord")
        var subs: [NSPredicate] = []
        if !from.isEmpty { subs.append(NSPredicate(format: "cityFrom CONTAINS[cd] %@", from)) }
        if !to.isEmpty { subs.append(NSPredicate(format: "cityTo CONTAINS[cd] %@", to)) }
        if subs.isEmpty {
            req.predicate = nil
        } else {
            req.predicate = NSCompoundPredicate(andPredicateWithSubpredicates: subs)
        }
        results = (try? stack.container.viewContext.fetch(req)) ?? []
        table.reloadData()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { results.count }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let c = tableView.dequeueReusableCell(withIdentifier: "c", for: indexPath)
        let mo = results[indexPath.row]
        let cf = mo.value(forKey: "cityFrom") as? String ?? ""
        let ct = mo.value(forKey: "cityTo") as? String ?? ""
        let comp = mo.value(forKey: "company") as? String ?? ""
        let price = mo.value(forKey: "price") as? Double ?? 0
        c.textLabel?.numberOfLines = 0
        c.textLabel?.text = "\(cf) → \(ct)\n\(comp) — \(String(format: "%.2f BYN", price))"
        return c
    }
}
