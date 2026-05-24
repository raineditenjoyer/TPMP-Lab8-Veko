import Foundation
import CoreData

enum BusCoreModel {
    static func model() -> NSManagedObjectModel {
        let m = NSManagedObjectModel()
        let e = NSEntityDescription()
        e.name = "BusRide"
        e.managedObjectClassName = NSStringFromClass(NSManagedObject.self)
        func s(_ name: String) -> NSAttributeDescription {
            let a = NSAttributeDescription()
            a.name = name
            a.attributeType = .stringAttributeType
            a.isOptional = false
            return a
        }
        let fare = NSAttributeDescription()
        fare.name = "fare"
        fare.attributeType = .doubleAttributeType
        fare.isOptional = false
        fare.defaultValue = 0

        let dep = NSAttributeDescription()
        dep.name = "departureHHmm"
        dep.attributeType = .stringAttributeType
        dep.isOptional = true

        e.properties = [s("originRu"), s("destinationRu"), s("carrier"), fare, dep]
        m.entities = [e]
        return m
    }
}

final class BusCoreStack {
    let container: NSPersistentContainer
    init() {
        container = NSPersistentContainer(name: "task22_bus", managedObjectModel: BusCoreModel.model())
        container.loadPersistentStores { _, er in
            if let er { fatalError("\(er)") }
        }
        seedIfNeeded()
    }

    private func seedIfNeeded() {
        let ctx = container.viewContext
        let f = NSFetchRequest<NSManagedObject>(entityName: "BusRide")
        f.fetchLimit = 1
        guard (try? ctx.count(for: f)) ?? 1 == 0 else { return }

        let rides: [(String, String, String, Double, String)] = [
            ("Гродно", "Лида", "АвтоГродно", 10.40, "08:05"),
            ("Гродно", "Лида", "МаршЭкспрес", 9.70, "15:55"),
            ("Лида", "Гродно", "ЛидАвтолайнс", 9.95, "18:05"),
            ("Гродно", "Слоним", "ПолесьеRide", 12.10, "09:20"),
            ("Слоним", "Лида", "БярозаТурБус", 8.05, "11:00"),
            ("Гродно", "Волковыск", "Граница+", 13.85, "07:10"),
            ("Волковыск", "Сморгонь", "Регіональны", 6.95, "14:05"),
            ("Гродно", "Скидель", "Гарадскі 12", 2.95, "06:30"),
            ("Скидель", "Берестовица", "ВёскаЛайт", 3.95, "16:05"),
            ("Сморгонь", "Ошмяны", "Экспралінія", 5.40, "10:20"),
            ("Ошмяны", "Щучин", "ЖодзішкаТранс", 6.95, "12:05"),
            ("Щучин", "Зельва", "Радружны", 4.60, "17:05"),
            ("Зельва", "Масты", "Нёман+", 7.95, "08:05"),
            ("Мосты", "Гродно", "СтолінМаршут", 8.90, "19:00"),
            ("Ивье", "Волковыск", "Памежны", 6.40, "13:20"),
            ("Волковыск", "Слоним", "БраслаўТрайв", 5.95, "09:10")
        ]
        for row in rides {
            let mo = NSEntityDescription.insertNewObject(forEntityName: "BusRide", into: ctx)
            mo.setValue(row.0, forKey: "originRu")
            mo.setValue(row.1, forKey: "destinationRu")
            mo.setValue(row.2, forKey: "carrier")
            mo.setValue(row.3, forKey: "fare")
            mo.setValue(row.4, forKey: "departureHHmm")
        }
        try? ctx.save()
    }
}
