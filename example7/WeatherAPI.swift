import Foundation

enum OpenWeatherConfig {
    static var apiKey: String {
        Bundle.main.object(forInfoDictionaryKey: "OPENWEATHER_API_KEY") as? String ?? ""
    }
}

struct WeatherAPI {
    func fetch(city: String, completion: @escaping (Result<(city: String, temp: Double, description: String), Error>) -> Void) {
        let key = OpenWeatherConfig.apiKey
        guard !key.isEmpty else {
            completion(.failure(NSError(domain: "lab8", code: 1, userInfo: [NSLocalizedDescriptionKey: "Нет OPENWEATHER_API_KEY в Info.plist"])) )
            return
        }
        var c = CharacterSet.urlQueryAllowed
        c.remove(charactersIn: "&+=")
        let q = city.addingPercentEncoding(withAllowedCharacters: c) ?? city
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(q),BY&appid=\(key)&units=metric&lang=ru"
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
                let dec = JSONDecoder()
                let r = try dec.decode(OpenWeatherResponse.self, from: data)
                let desc = r.weather.first?.description ?? ""
                DispatchQueue.main.async {
                    completion(.success((city: r.name, temp: r.main.temp, description: desc)))
                }
            } catch {
                DispatchQueue.main.async { completion(.failure(error)) }
            }
        }.resume()
    }
}

private struct OpenWeatherResponse: Decodable {
    struct MainResp: Decodable { let temp: Double }
    struct W: Decodable { let description: String }
    let main: MainResp
    let weather: [W]
    let name: String
}
