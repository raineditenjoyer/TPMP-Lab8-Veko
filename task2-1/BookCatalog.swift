import Foundation

struct BookItem: Codable {
    /// Ключ для `Localizable.strings`
    let title_key: String
    let author_key: String
    let symbol_name: String
    let year: String
}

enum BooksCatalog {
    static func loadBundleList() throws -> [BookItem] {
        guard let url = Bundle.main.url(forResource: "Books", withExtension: "plist") else {
            throw NSError(domain: "task21", code: 0, userInfo: [NSLocalizedDescriptionKey: "Books.plist"])
        }
        let data = try Data(contentsOf: url)
        return try PropertyListDecoder().decode([BookItem].self, from: data)
    }
}
