import Foundation
import CoreData

enum Lesson6CoreDataModel {
    static func studentModel() -> NSManagedObjectModel {
        let model = NSManagedObjectModel()
        let e = NSEntityDescription()
        e.name = "Student"
        e.managedObjectClassName = NSStringFromClass(NSManagedObject.self)
        let name = NSAttributeDescription()
        name.name = "name"
        name.attributeType = .stringAttributeType
        name.isOptional = false
        e.properties = [name]
        model.entities = [e]
        return model
    }
}

final class StudentsCoreStack {
    let container: NSPersistentContainer
    init() {
        container = NSPersistentContainer(name: "Lesson6", managedObjectModel: Lesson6CoreDataModel.studentModel())
        container.loadPersistentStores { _, e in
            if let e { fatalError("\(e)") }
        }
    }
}
