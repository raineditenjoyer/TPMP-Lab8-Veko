import UIKit

final class DemoViewController: UIViewController {

    private let stack = UIStackView()
    private let nameField = UITextField()
    private let valueField = UITextField()

    override func loadView() {
        view = UIView()
        view.backgroundColor = .systemBackground
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        nameField.placeholder = "Ключ (например, city)"
        nameField.borderStyle = .roundedRect
        valueField.placeholder = "Значение"
        valueField.borderStyle = .roundedRect
        let save = UIButton(type: .system)
        save.setTitle("Записать в plist на диске", for: .normal)
        save.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)
        let load = UIButton(type: .system)
        load.setTitle("Загрузить plist", for: .normal)
        load.addTarget(self, action: #selector(loadTapped), for: .touchUpInside)
        stack.addArrangedSubview(nameField)
        stack.addArrangedSubview(valueField)
        stack.addArrangedSubview(save)
        stack.addArrangedSubview(load)
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24)
        ])
    }

    private var plistURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("preferences.plist")
    }

    @objc private func saveTapped() {
        guard let key = nameField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !key.isEmpty else {
            alert("Укажите ключ")
            return
        }
        let value = valueField.text ?? ""
        var dict = (NSDictionary(contentsOf: plistURL) as? [String: Any]) ?? [:]
        dict[key] = value
        guard (dict as NSDictionary).write(to: plistURL, atomically: true) else {
            alert("Не удалось сохранить")
            return
        }
        alert("Сохранено в \(plistURL.lastPathComponent)")
    }

    @objc private func loadTapped() {
        guard let dict = NSDictionary(contentsOf: plistURL) as? [String: Any] else {
            alert("plist пуст или не найден")
            return
        }
        let text = dict.map { "\($0.key): \($0.value)" }.sorted().joined(separator: "\n")
        alert(text.isEmpty ? "Пусто" : text)
    }

    private func alert(_ message: String) {
        let a = UIAlertController(title: "Пример plist", message: message, preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "OK", style: .default))
        present(a, animated: true)
    }
}
