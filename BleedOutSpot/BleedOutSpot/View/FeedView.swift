//
//  FeedView.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import SwiftUI

struct FeedView: View {
    var posts = SampleData.shared.posts
    
    var body: some View {
        LazyVStack {
            ForEach(posts, id: \.self) { post in
                HStack {
                    AsyncImage(url: URL(string: ""))
                }
            }
        }
    }
}

#Preview {
    FeedView()
}
