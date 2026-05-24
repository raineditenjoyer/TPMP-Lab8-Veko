import UIKit
import CoreData

final class StudentsTableController: UITableViewController {

    private let stack: StudentsCoreStack
    private var items: [NSManagedObject] = []

    init(stack: StudentsCoreStack) {
        self.stack = stack
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:)") }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Студенты (Core Data)"
        navigationItem.rightBarButtonItems = [
            UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(add)),
            UIBarButtonItem(barButtonSystemItem: .refresh, target: self, action: #selector(load))
        ]
        load()
    }

    @objc private func load() {
        let r = NSFetchRequest<NSManagedObject>(entityName: "Student")
        r.sortDescriptors = [NSSortDescriptor(key: "name", ascending: true, selector: #selector(NSString.caseInsensitiveCompare(_:)))]
        items = (try? stack.container.viewContext.fetch(r)) ?? []
        tableView.reloadData()
    }

    @objc private func add() {
        let ac = UIAlertController(title: "Новый студент", message: nil, preferredStyle: .alert)
        ac.addTextField { $0.placeholder = "ФИО" }
        ac.addAction(UIAlertAction(title: "Отмена", style: .cancel))
        ac.addAction(UIAlertAction(title: "Сохранить", style: .default, handler: { [weak self] _ in
            guard let self, let txt = ac.textFields?.first?.text?.trimmingCharacters(in: .whitespacesAndNewlines), !txt.isEmpty else { return }
            let ctx = self.stack.container.viewContext
            let mo = NSEntityDescription.insertNewObject(forEntityName: "Student", into: ctx)
            mo.setValue(txt, forKey: "name")
            try? ctx.save()
            self.load()
        }))
        present(ac, animated: true)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { items.count }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let c = tableView.dequeueReusableCell(withIdentifier: "cell") ?? UITableViewCell(style: .default, reuseIdentifier: "cell")
        c.textLabel?.text = items[indexPath.row].value(forKey: "name") as? String
        return c
    }

    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        guard editingStyle == .delete else { return }
        let ctx = stack.container.viewContext
        ctx.delete(items[indexPath.row])
        try? ctx.save()
        load()
    }
}
