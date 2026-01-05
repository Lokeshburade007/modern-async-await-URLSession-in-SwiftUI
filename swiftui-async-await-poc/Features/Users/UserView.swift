//
//  UserView.swift
//  swiftui-async-await-poc
//
//  Created by Lokesh Burade on 05/01/26.
//

import SwiftUI

struct UserView: View {

    @StateObject private var viewModel = UserViewModel(
        service: DefaultUserService(
            client: URLSessionNetworkClient()
        )
    )

    var body: some View {
        VStack(spacing: 12) {

            if viewModel.isLoading {
                ProgressView()
            }

            if let user = viewModel.user {
                Text(user.name)
                    .font(.headline)

                Text(user.email)
                    .foregroundColor(.secondary)
            }

            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
            }
            
            Button("Reload") {
                Task {
                    await viewModel.loadUser()
                }
            }
        }
        .task {
            await viewModel.loadUser()
        }
        .padding()
    }
}
