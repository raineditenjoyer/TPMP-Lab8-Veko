import UIKit
import CoreLocation

final class LocationDemoViewController: UIViewController, CLLocationManagerDelegate {

    private let manager = CLLocationManager()
    private let label = UILabel()
    private let button = UIButton(type: .system)

    override func loadView() {
        view = UIView()
        view.backgroundColor = .systemBackground
        label.numberOfLines = 0
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Запросить одно местоположение", for: .normal)
        button.addTarget(self, action: #selector(requestOnce), for: .touchUpInside)
        view.addSubview(label)
        view.addSubview(button)
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            label.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor, constant: -40),
            button.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 20),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
        manager.delegate = self
        label.text = "Нажмите кнопку после выдачи разрешения."
    }

    @objc private func requestOnce() {
        let status = manager.authorizationStatus
        if status == .notDetermined {
            manager.requestWhenInUseAuthorization()
        }
        manager.requestLocation()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let coord = locations.last?.coordinate else { return }
        label.text = String(format: "lat: %.6f\nlon: %.6f\naccuracy %.0f м", coord.latitude, coord.longitude, locations.last!.horizontalAccuracy)
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        label.text = "Ошибка: \(error.localizedDescription)"
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let s = manager.authorizationStatus
        if s == .denied || s == .restricted {
            label.text = "Доступ к геолокации отклонён. Включите в Настройках."
        }
    }
}
