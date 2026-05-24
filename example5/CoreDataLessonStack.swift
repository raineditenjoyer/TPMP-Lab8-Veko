import Foundation
import CoreData

enum Lab8CoreData {
    static func routeModel() -> NSManagedObjectModel {
        let model = NSManagedObjectModel()
        let e = NSEntityDescription()
        e.name = "RouteRecord"
        e.managedObjectClassName = NSStringFromClass(NSManagedObject.self)

        func str(_ name: String) -> NSAttributeDescription {
            let a = NSAttributeDescription()
            a.name = name
            a.attributeType = .stringAttributeType
            a.isOptional = false
            return a
        }
        let price = NSAttributeDescription()
        price.name = "price"
        price.attributeType = .doubleAttributeType
        price.isOptional = false
        price.defaultValue = 0

        e.properties = [str("cityFrom"), str("cityTo"), str("company"), price]
        model.entities = [e]
        return model
    }

    static func makeContainer(model: NSManagedObjectModel) -> NSPersistentContainer {
        NSPersistentContainer(name: "Lab8Lesson", managedObjectModel: model)
    }
}

final class CoreDataLessonStack {
    let container: NSPersistentContainer
    init() {
        let model = Lab8CoreData.routeModel()
        container = Lab8CoreData.makeContainer(model: model)
        container.loadPersistentStores { _, err in
            if let err { fatalError("Core Data \(err)") }
        }
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        seedIfNeeded(context: container.viewContext)
    }

    func saveContext() throws {
        let c = container.viewContext
        if c.hasChanges {
            try c.save()
        }
    }

    private func seedIfNeeded(context: NSManagedObjectContext) {
        let fetch = NSFetchRequest<NSManagedObject>(entityName: "RouteRecord")
        fetch.fetchLimit = 1
        guard (try? context.count(for: fetch)) ?? 1 == 0 else { return }

        let samples: [(String, String, String, Double)] = [
            ("Гродно", "Лида", "БеларусьТурБус", 8.50),
            ("Гродно", "Слоним", "АвтоЛаб", 12),
            ("Лида", "Волковыск", "БрестСтрансли", 6.20),
            ("Сморгонь", "Ошмяны", "ГродноBus", 5),
            ("Гродно", "Берестовица", "Маршрут 18", 3.40),
            ("Щучин", "Скидель", "ПолесьеRide", 4.10)
        ]
        for row in samples {
            let mo = NSEntityDescription.insertNewObject(forEntityName: "RouteRecord", into: context)
            mo.setValue(row.0, forKey: "cityFrom")
            mo.setValue(row.1, forKey: "cityTo")
            mo.setValue(row.2, forKey: "company")
            mo.setValue(row.3, forKey: "price")
        }
        try? saveContext()
    }
}
