//
//  UserService.swift
//  swiftui-async-await-poc
//
//  Created by Lokesh Burade on 05/01/26.
//


protocol UserService {
    func fetchUser(id: Int) async throws -> User
}

final class DefaultUserService: UserService {

    private let client: NetworkClient

    init(client: NetworkClient) {
        self.client = client
    }

    func fetchUser(id: Int) async throws -> User {
        try await client.request(UserAPI.getUser(id: id))
    }
}
