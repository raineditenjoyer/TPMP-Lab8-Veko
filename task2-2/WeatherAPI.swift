import Foundation

enum OpenWeatherConfigBus {
    static var apiKey: String {
        Bundle.main.object(forInfoDictionaryKey: "OPENWEATHER_API_KEY") as? String ?? ""
    }
}

struct WeatherAPIService {
    func fetch(city: String, completion: @escaping (Result<(city: String, temp: Double, description: String), Error>) -> Void) {
        let key = OpenWeatherConfigBus.apiKey
        guard !key.isEmpty else {
            completion(.failure(NSError(
                domain: "task22",
                code: 1,
                userInfo: [NSLocalizedDescriptionKey: "Добавьте OPENWEATHER_API_KEY в Info.plist."]
            )))
            return
        }
        let allowed = CharacterSet.urlQueryAllowed
        let qCity = city.addingPercentEncoding(withAllowedCharacters: allowed) ?? city
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(qCity),BY&appid=\(key)&units=metric&lang=ru"
        guard let url = URL(string: urlString) else {
            completion(.failure(URLError(.badURL)))
            return
        }
        URLSession.shared.dataTask(with: url) { data, _, err in
            if let err {
                DispatchQueue.main.async { completion(.failure(err)) }
                return
            }
            guard let data else {
                DispatchQueue.main.async { completion(.failure(URLError(.badServerResponse))) }
                return
            }
            do {
                let r = try JSONDecoder().decode(OW.self, from: data)
                let desc = r.weather.first?.description ?? ""
                DispatchQueue.main.async {
                    completion(.success((city: r.name, temp: r.main.temp, description: desc)))
                }
            } catch {
                DispatchQueue.main.async { completion(.failure(error)) }
            }
        }.resume()
    }

    private struct OW: Decodable {
        struct M: Decodable { let temp: Double }
        struct W: Decodable { let description: String }
        let main: M
        let weather: [W]
        let name: String
    }
}
