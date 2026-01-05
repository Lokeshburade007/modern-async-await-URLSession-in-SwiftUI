//
//  UserAPI.swift
//  swiftui-async-await-poc
//
//  Created by Lokesh Burade on 05/01/26.
//


import Foundation

enum UserAPI {
    case getUser(id: Int)
}

extension UserAPI: Endpoint {

    var baseURL: URL {
        URL(string: "https://jsonplaceholder.typicode.com")!
    }

    var path: String {
        switch self {
        case .getUser(let id):
            return "users/\(id)"
        }
    }

    var method: HTTPMethod { .get }
    var headers: [String : String]? { nil }
    var body: Data? { nil }
}
