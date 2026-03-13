//
//  F1Controller.swift
//  FanF1App
//
//  Created by Beatriz Enríquez on 23/02/26.
//

import Foundation

protocol F1ControllerProtocol {
    func fetchDrivers() async throws -> [Drivers]
}

enum F1NetworkError: Error {
    case invalidURL
    case httpStatus(Int, Data)
    case decoding(Error)
    case transport(Error)
}

actor F1Controller: F1ControllerProtocol {

    // Si quieres cachear el último resultado, mejor esto:
    private var cachedDrivers: [Drivers] = []

    private let session: URLSession
    private let baseURL = URL(string: "https://api.openf1.org")!
    private let sessionKey: Int

    // Mantengo tu init parecido; "drivers: Drivers" realmente no aplica
    // para la lista completa, pero lo dejo para no romper tu firma.
    init(
        session: URLSession = .shared,
        sessionKey: Int = 9158
    ) {
       
        self.session = session
        self.sessionKey = sessionKey
    }

    func fetchDrivers() async throws -> [Drivers] {
        let url = try makeDriversURL(sessionKey: sessionKey)

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        do {
            let (data, response) = try await session.data(for: request)

            if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
                throw F1NetworkError.httpStatus(http.statusCode, data)
            }

            do {
                let decoded = try JSONDecoder().decode([Drivers].self, from: data)
                // Cache opcional (bien para actor)
            
                self.cachedDrivers = decoded
                return decoded
            } catch {
                throw F1NetworkError.decoding(error)
            }

        } catch let err as F1NetworkError {
            throw err
        } catch {
            throw F1NetworkError.transport(error)
        }
    }

    // MARK: - Helpers

    private func makeDriversURL(sessionKey: Int) throws -> URL {
        let endpoint = baseURL.appendingPathComponent("v1/drivers")
        var components = URLComponents(url: endpoint, resolvingAgainstBaseURL: false)
        components?.queryItems = [
            URLQueryItem(name: "session_key", value: String(sessionKey))
        ]

        guard let url = components?.url else { throw F1NetworkError.invalidURL }
        return url
    }
}
