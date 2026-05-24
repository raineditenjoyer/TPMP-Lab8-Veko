import UIKit

final class BookDetailViewController: UIViewController {

    private let item: BookItem

    init(item: BookItem) {
        self.item = item
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:)") }

    override func loadView() {
        view = UIView()
        view.backgroundColor = .systemBackground

        let img = UIImageView(image: UIImage(systemName: item.symbol_name))
        img.tintColor = .label
        img.contentMode = .scaleAspectFit
        img.translatesAutoresizingMaskIntoConstraints = false

        let t = UILabel()
        t.numberOfLines = 0
        t.font = .preferredFont(forTextStyle: .title2)
        t.text = NSLocalizedString(item.title_key, comment: "")

        let a = UILabel()
        a.numberOfLines = 0
        a.font = .preferredFont(forTextStyle: .body)
        a.textColor = .secondaryLabel
        a.text = NSLocalizedString(item.author_key, comment: "")

        let y = UILabel()
        y.text = NSLocalizedString("detail_year_fmt", comment: "") + ": \(item.year)"
        [t, a, y].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }

        let stack = UIStackView(arrangedSubviews: [img, t, a, y])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            img.heightAnchor.constraint(equalToConstant: 120),
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24)
        ])
        title = NSLocalizedString("detail_nav_title", comment: "")
    }
}
