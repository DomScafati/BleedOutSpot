//
//  AuthorRow.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/29/26.
//

import SwiftUI
import ModelPaints

struct AuthorRow: View {
    let post: Post

    var body: some View {
        HStack(spacing: 12) {
            Image("sample_2")
                .resizable()
                .scaledToFill()
                .frame(width: 44, height: 44)
                .clipShape(.circle)
                .overlay(Circle().stroke(Color.tallarnSand, lineWidth: 1.5))
                .allowsHitTesting(false)

            VStack(alignment: .leading, spacing: 0) {
                Text(post.user.name)
                    .font(.headline)
                    .foregroundStyle(Color.screamingSkull)

                Text(.fellAt(postedAt: post.postedAt.formatted(date: .abbreviated, time: .shortened)))
                    .font(.footnote)
                    .foregroundStyle(Color.zandriDust)
            }
        }
    }
}
