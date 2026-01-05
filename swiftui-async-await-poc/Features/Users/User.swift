//
//  User.swift
//  swiftui-async-await-poc
//
//  Created by Lokesh Burade on 05/01/26.
//

struct User: Decodable, Identifiable {
    let id: Int
    let name: String
    let email: String
}
