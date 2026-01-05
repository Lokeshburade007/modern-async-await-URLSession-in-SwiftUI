//
//  NetworkClient.swift
//  swiftui-async-await-poc
//
//  Created by Lokesh Burade on 05/01/26.
//


import Foundation

protocol NetworkClient {
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}
