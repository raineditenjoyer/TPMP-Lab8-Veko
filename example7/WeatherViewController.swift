import UIKit

final class WeatherViewController: UIViewController {

    private let api = WeatherAPI()
    private let field = UITextField()
    private let btn = UIButton(type: .system)
    private let label = UILabel()

    override func loadView() {
        view = UIView()
        view.backgroundColor = .systemBackground
        field.placeholder = "Гродно"
        field.borderStyle = .roundedRect
        field.text = "Гродно"
        field.translatesAutoresizingMaskIntoConstraints = false
        btn.setTitle("Загрузить прогноз", for: .normal)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(go), for: .touchUpInside)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center

        let stack = UIStackView(arrangedSubviews: [field, btn, label])
        stack.axis = .vertical
        stack.spacing = 14
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24)
        ])
        label.text = "Добавьте ключ OPENWEATHER_API_KEY (см. README)."
    }

    @objc private func go() {
        label.text = "Запрос..."
        api.fetch(city: field.text ?? "Гродно") { [weak self] res in
            guard let self else { return }
            switch res {
            case .failure(let err):
                self.label.text = "Ошибка: \(err.localizedDescription)"
            case .success(let t):
                self.label.text = String(format: "%@: %.1f °C\n%@", t.city, t.temp, t.description)
            }
        }
    }
}
