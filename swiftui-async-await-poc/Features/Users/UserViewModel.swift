//
//  UserViewModel.swift
//  swiftui-async-await-poc
//
//  Created by Lokesh Burade on 05/01/26.
//

import SwiftUI
internal import Combine

@MainActor
final class UserViewModel: ObservableObject {

    @Published var user: User?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let service: UserService

    init(service: UserService) {
        self.service = service
    }

    func loadUser() async {
        isLoading = true
        errorMessage = nil
        let digit = Int.random(in: 0...9)

        do {
            user = try await service.fetchUser(id: digit)
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}

