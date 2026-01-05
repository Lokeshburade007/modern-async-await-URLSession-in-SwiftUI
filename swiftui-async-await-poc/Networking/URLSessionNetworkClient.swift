//
//  URLSessionNetworkClient.swift
//  swiftui-async-await-poc
//
//  Created by Lokesh Burade on 05/01/26.
//

import Foundation

final class URLSessionNetworkClient: NetworkClient {

    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        let (data, response) = try await URLSession.shared.data(for: endpoint.urlRequest)

        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(T.self, from: data)
    }
}
