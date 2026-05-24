import UIKit
import MapKit
import CoreLocation

final class MapCoordsViewController: UIViewController {

    private let map = MKMapView()
    private let label = UILabel()

    override func loadView() {
        view = UIView()
        map.translatesAutoresizingMaskIntoConstraints = false
        map.delegate = self
        map.userTrackingMode = .none
        map.showsUserLocation = true
        label.numberOfLines = 0
        label.font = .preferredFont(forTextStyle: .footnote)
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(map)
        view.addSubview(label)
        NSLayoutConstraint.activate([
            map.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            map.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            map.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            map.bottomAnchor.constraint(equalTo: view.centerYAnchor, constant: 40),
            label.topAnchor.constraint(equalTo: map.bottomAnchor, constant: 12),
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
        label.text = "Долгое нажатие на карте — закрепить аннотацию и показать координаты."

        map.showsScale = true

        let gr = UILongPressGestureRecognizer(target: self, action: #selector(longPress(_:)))
        map.addGestureRecognizer(gr)
    }

    @objc private func longPress(_ g: UILongPressGestureRecognizer) {
        guard g.state == .began else { return }
        let pt = g.location(in: map)
        let coord = map.convert(pt, toCoordinateFrom: map)

        map.removeAnnotations(map.annotations)
        let pin = MKPointAnnotation()
        pin.coordinate = coord
        pin.title = "Выбрано"
        map.addAnnotation(pin)
        label.text = String(format: "%.6f, %.6f", coord.latitude, coord.longitude)

        map.setRegion(MKCoordinateRegion(center: coord, span: MKCoordinateSpan(latitudeDelta: 0.08, longitudeDelta: 0.08)), animated: true)
    }
}

extension MapCoordsViewController: MKMapViewDelegate {}
