//
//  TestF1.swift
//  FanF1App
//
//  Created by Beatriz Enríquez on 25/02/26.
//

import Foundation

struct User: Decodable {
    let id: Int
    let name: String
}

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case httpStatus(Int)
    case decoding(Error)
}

final class APIClient {
    private let session: URLSession
    private let baseURL: URL

    init(baseURL: URL, session: URLSession = .shared) {
        self.baseURL = baseURL
        self.session = session
    }

    func fetchUsers() async throws -> [User] {
        // 1) Construir URL
        let url = baseURL.appendingPathComponent("/users")

        // 2) Hacer request
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.timeoutInterval = 10

        // 3) Llamada async
        let (data, response) = try await session.data(for: request)

        // 4) Validar respuesta HTTP
        guard let http = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        guard (200...299).contains(http.statusCode) else {
            throw APIError.httpStatus(http.statusCode)
        }
        
        do {
            // 5) Decode JSON
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode([User].self, from: data)
        }catch {
            throw APIError.decoding(error)
        }
    }
}


