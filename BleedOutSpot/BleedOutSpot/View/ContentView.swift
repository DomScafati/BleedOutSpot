//
//  ContentView.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var routerPath = Router()
    
    var body: some View {
        NavigationStack(path: $routerPath.path) {
            FeedView()
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .post:
                        PostView()
                    case .newPost:
                        NewPostView()
                    case .profile:
                        ProfileView()
                    case .settings:
                        PostView() // settings view not done
                    }
                }
        }
        .environment(routerPath)
    }
}

#Preview {
    ContentView()
}
