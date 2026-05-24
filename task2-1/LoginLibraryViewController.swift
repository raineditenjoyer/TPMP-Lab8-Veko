import UIKit

enum AuthSessionLibrary {
    private static let kLogin = "task21_logged_login"

    static var isLoggedIn: Bool {
        !(UserDefaults.standard.string(forKey: kLogin) ?? "").isEmpty
    }

    static func save(login: String) {
        UserDefaults.standard.set(login, forKey: kLogin)
    }

    static func logout() {
        UserDefaults.standard.removeObject(forKey: kLogin)
    }

    static var displayName: String {
        UserDefaults.standard.string(forKey: kLogin) ?? ""
    }
}

final class LoginLibraryViewController: UIViewController {

    private let login = UITextField()
    private let pass = UITextField()
    private let segment = UISegmentedControl(items: [
        NSLocalizedString("segment_signin", comment: ""),
        NSLocalizedString("segment_signup", comment: "")
    ])
    private let go = UIButton(type: .system)

    override func loadView() {
        view = UIView()
        view.backgroundColor = .systemBackground
        title = NSLocalizedString("library_auth_title", comment: "")

        [login, pass].forEach {
            $0.borderStyle = .roundedRect
            $0.autocapitalizationType = .none
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        login.placeholder = NSLocalizedString("ph_login", comment: "")
        pass.placeholder = NSLocalizedString("ph_password", comment: "")
        pass.isSecureTextEntry = true

        segment.selectedSegmentIndex = 0
        segment.translatesAutoresizingMaskIntoConstraints = false

        go.setTitle(NSLocalizedString("btn_continue", comment: ""), for: .normal)
        go.addTarget(self, action: #selector(done), for: .touchUpInside)
        go.translatesAutoresizingMaskIntoConstraints = false

        let stack = UIStackView(arrangedSubviews: [segment, login, pass, go])
        stack.axis = .vertical
        stack.spacing = 14
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24)
        ])
    }

    @objc private func done() {
        let l = (login.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        let p = pass.text ?? ""
        guard !l.isEmpty, !p.isEmpty else {
            alert(NSLocalizedString("err_fill_fields", comment: ""))
            return
        }
        let k = "task21_cred_\(l)"
        if segment.selectedSegmentIndex == 1 {
            UserDefaults.standard.set(p, forKey: k)
            AuthSessionLibrary.save(login: l)
            navigationController?.setViewControllers([LibraryCollectionViewController()], animated: true)
        } else {
            let saved = UserDefaults.standard.string(forKey: k)
            guard saved == p else {
                alert(NSLocalizedString("err_bad_login", comment: ""))
                return
            }
            AuthSessionLibrary.save(login: l)
            navigationController?.setViewControllers([LibraryCollectionViewController()], animated: true)
        }
    }

    private func alert(_ m: String) {
        let a = UIAlertController(title: nil, message: m, preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "OK", style: .default))
        present(a, animated: true)
    }
}
