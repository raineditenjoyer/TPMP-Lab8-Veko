import UIKit

final class LibraryCollectionViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {

    private var books: [BookItem] = []
    private var collection: UICollectionView!

    override func loadView() {
        view = UIView()
        view.backgroundColor = .systemBackground
        title = NSLocalizedString("library_title", comment: "")
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: NSLocalizedString("btn_logout", comment: ""),
            style: .plain,
            target: self,
            action: #selector(logout)
        )

        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "\(AuthSessionLibrary.displayName)",
            style: .plain,
            target: nil,
            action: nil
        )

        let flow = UICollectionViewFlowLayout()
        let w = UIScreen.main.bounds.width
        flow.itemSize = CGSize(width: (w - 48) / 2, height: 180)
        flow.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        flow.minimumInteritemSpacing = 8

        collection = UICollectionView(frame: .zero, collectionViewLayout: flow)
        collection.backgroundColor = .clear
        collection.translatesAutoresizingMaskIntoConstraints = false
        collection.register(BookCell.self, forCellWithReuseIdentifier: "cell")
        collection.dataSource = self
        collection.delegate = self
        view.addSubview(collection)

        NSLayoutConstraint.activate([
            collection.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collection.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collection.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collection.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        loadBooks()
    }

    private func loadBooks() {
        do {
            books = try BooksCatalog.loadBundleList()
            collection.reloadData()
        } catch {
            books = []
        }
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        books.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let c = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! BookCell
        c.configure(book: books[indexPath.item])
        return c
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let book = books[indexPath.item]
        navigationController?.pushViewController(BookDetailViewController(item: book), animated: true)
    }

    @objc private func logout() {
        AuthSessionLibrary.logout()
        navigationController?.setViewControllers([LoginLibraryViewController()], animated: true)
    }
}

final class BookCell: UICollectionViewCell {
    private let img = UIImageView()
    private let label = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 12
        contentView.backgroundColor = .secondarySystemGroupedBackground

        img.translatesAutoresizingMaskIntoConstraints = false
        img.contentMode = .scaleAspectFit
        label.font = .preferredFont(forTextStyle: .caption1)
        label.numberOfLines = 2
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(img)
        contentView.addSubview(label)

        NSLayoutConstraint.activate([
            img.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            img.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            img.widthAnchor.constraint(equalToConstant: 72),
            img.heightAnchor.constraint(equalToConstant: 92),
            label.topAnchor.constraint(equalTo: img.bottomAnchor, constant: 10),
            label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 6),
            label.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -6)
        ])
    }

    required init?(coder: NSCoder) { fatalError("init(coder:)") }

    func configure(book: BookItem) {
        let sym = UIImage(systemName: book.symbol_name) ?? UIImage(systemName: "book")
        img.image = sym
        img.tintColor = .label
        label.text = NSLocalizedString(book.title_key, comment: "")
    }
}
