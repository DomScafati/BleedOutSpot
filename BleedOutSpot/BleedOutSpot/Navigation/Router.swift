//
//  Router.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import Foundation

enum Route: Hashable {
    case post(Post, showComments: Bool)
    case newPost
    case profile
    case settings
}

@Observable
class Router {
    var path: [Route] = []
    
    func push(_ route: Route) {
        path.append(route)
    }
    
    func pop() {
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeAll()
    }
}
