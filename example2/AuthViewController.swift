import UIKit

/// Простое «Хранилище для пользователя»: логин/пароль в `UserDefaults` (методичка 1.2).
final class AuthViewController: UIViewController {

    private let segment = UISegmentedControl(items: ["Вход", "Регистрация"])
    private let loginField = UITextField()
    private let passField = UITextField()

    override func loadView() {
        view = UIView()
        view.backgroundColor = .systemBackground

        segment.selectedSegmentIndex = 0
        segment.translatesAutoresizingMaskIntoConstraints = false

        [loginField, passField].forEach {
            $0.borderStyle = .roundedRect
            $0.autocapitalizationType = .none
            $0.autocorrectionType = .no
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        loginField.placeholder = "Логин"
        loginField.keyboardType = .asciiCapable
        passField.placeholder = "Пароль"
        passField.isSecureTextEntry = true

        let go = UIButton(type: .system)
        go.setTitle("Готово", for: .normal)
        go.addTarget(self, action: #selector(complete), for: .touchUpInside)
        go.translatesAutoresizingMaskIntoConstraints = false

        let logout = UIButton(type: .system)
        logout.setTitle("Выход (удалить сессию)", for: .normal)
        logout.addTarget(self, action: #selector(signOut), for: .touchUpInside)
        logout.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(segment)
        view.addSubview(loginField)
        view.addSubview(passField)
        view.addSubview(go)
        view.addSubview(logout)

        NSLayoutConstraint.activate([
            segment.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            segment.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            loginField.topAnchor.constraint(equalTo: segment.bottomAnchor, constant: 24),
            loginField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            loginField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            passField.topAnchor.constraint(equalTo: loginField.bottomAnchor, constant: 12),
            passField.leadingAnchor.constraint(equalTo: loginField.leadingAnchor),
            passField.trailingAnchor.constraint(equalTo: loginField.trailingAnchor),

            go.topAnchor.constraint(equalTo: passField.bottomAnchor, constant: 20),
            go.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            logout.topAnchor.constraint(equalTo: go.bottomAnchor, constant: 16),
            logout.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    private let defaultsKey = "lab8_demo_registered_user_login"
    private let passwordKeySuffix = "_password_plain_demo"

    @objc private func complete() {
        let login = (loginField.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        let pass = passField.text ?? ""
        guard !login.isEmpty, !pass.isEmpty else {
            show("Заполните логин и пароль.")
            return
        }
        if segment.selectedSegmentIndex == 1 {
            UserDefaults.standard.set(login, forKey: defaultsKey)
            UserDefaults.standard.set(pass, forKey: login + passwordKeySuffix)
            show("Регистрация сохранена в UserDefaults.")
        } else {
            let savedLogin = UserDefaults.standard.string(forKey: defaultsKey) ?? ""
            let savedPass = UserDefaults.standard.string(forKey: savedLogin + passwordKeySuffix)
            guard savedLogin == login, savedPass == pass else {
                show("Ошибка входа.")
                return
            }
            navigationController?.setViewControllers([WelcomeViewController()], animated: true)
        }
    }

    @objc private func signOut() {
        if let login = UserDefaults.standard.string(forKey: defaultsKey) {
            UserDefaults.standard.removeObject(forKey: login + passwordKeySuffix)
            UserDefaults.standard.removeObject(forKey: defaultsKey)
        }
        show("Сессия очищена.")
    }

    private func show(_ message: String) {
        let a = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "OK", style: .default))
        present(a, animated: true)
    }
}

final class WelcomeViewController: UIViewController {
    override func loadView() {
        view = UIView()
        view.backgroundColor = .systemBackground
        let label = UILabel()
        label.text = "Добро пожаловать!\nВы «вошли», данные брались из UserDefaults."
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24)
        ])
    }
}
