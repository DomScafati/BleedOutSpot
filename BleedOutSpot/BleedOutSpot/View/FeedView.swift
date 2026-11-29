//
//  FeedView.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import SwiftUI
import ModelPaints

struct FeedView: View {
    var posts = SampleData.shared.posts
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 20) {
                ForEach(posts, id: \.self) { post in
                    card(post: post)
                }
            }
            .padding(16)
        }
        .background(Color.feedBackground)
        .safeAreaInset(edge: .top, spacing: 0) { header }
        .safeAreaInset(edge: .bottom, spacing: 0) { bottomBar }
        .fontDesign(.serif)
    }
    
    var header: some View {
        VStack(spacing: 2) {
            Text("Bleed Out Spot")
                .font(.largeTitle.bold())
                .foregroundStyle(Color.screamingSkull)
            
            Text("CHRONICLE OF THE FALLEN")
                .font(.caption)
                .tracking(3)
                .foregroundStyle(Color.tallarnSand)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Color.barBackground)
        .overlay(alignment: .bottom) { hairline }
    }
    
    func card(post: Post) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            // Header
            HStack(spacing: 12) {
                Image("sample_2")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 44, height: 44)
                    .clipShape(.circle)
                    .overlay(Circle().stroke(Color.tallarnSand, lineWidth: 1.5))
                
                VStack(alignment: .leading, spacing: 0) {
                    Text(post.user.name)
                        .font(.headline)
                        .foregroundStyle(Color.screamingSkull)
                    
                    Text("Fell \(post.postedAt.formatted(date: .abbreviated, time: .shortened))")
                        .font(.footnote)
                        .foregroundStyle(Color.zandriDust)
                }
            }
            .padding(14)
            
            // Image: the clear color sets the size, so the photo can't stretch the card
            Color.clear
                .frame(height: 220)
                .overlay {
                    Image("sample_1")
                        .resizable()
                        .scaledToFill()
                }
                .clipped()
                .padding(.horizontal, 6)
            
            // Cause
            if let cause = post.causeOfDeath {
                VStack(alignment: .leading, spacing: 8) {
                    Text("CAUSE OF DEATH")
                        .font(.caption)
                        .tracking(2)
                        .foregroundStyle(Color.tallarnSand)
                    
                    Text(cause)
                        .font(.title3)
                        .italic()
                        .foregroundStyle(Color.screamingSkull)
                }
                .padding(.horizontal, 14)
                .padding(.top, 16)
            }
            
            cardDivider
                .padding(.top, 14)
            
            // Location
            HStack(spacing: 12) {
                Image(systemName: "mappin.and.ellipse")
                    .foregroundStyle(Color.wazdakkaRed)
                
                Button {
                    print("test")
                } label: {
                    Text(post.location)
                        .font(.subheadline)
                        .foregroundStyle(Color.screamingSkull)
                        .underline()
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }
            }
            .padding(14)
            
            cardDivider
            
            // Comments
            HStack(spacing: 12) {
                Image(systemName: "bubble.left")
                
                Text("^[\(post.comments.count) whisper](inflect: true)")
            }
            .font(.subheadline)
            .foregroundStyle(Color.zandriDust)
            .padding(14)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.cardBackground, in: .rect(cornerRadius: 6))
        .overlay {
            RoundedRectangle(cornerRadius: 6)
                .stroke(Color.agraxEarthshade, lineWidth: 1)
        }
    }
    
    var bottomBar: some View {
        HStack {
            Button("CHRONICLE") { }
                .foregroundStyle(Color.tallarnSand)
                .frame(maxWidth: .infinity)
            
            Button { } label: {
                Image(systemName: "plus")
                    .font(.title2.bold())
                    .foregroundStyle(Color.screamingSkull)
                    .frame(width: 60, height: 60)
                    .background(Color.khorneRed, in: .circle)
                    .overlay(Circle().stroke(Color.tallarnSand, lineWidth: 2))
            }
            .accessibilityLabel("New post")
            
            Button("PROFILE") { }
                .foregroundStyle(Color.zandriDust)
                .frame(maxWidth: .infinity)
        }
        .font(.caption)
        .tracking(1)
        .padding(.vertical, 10)
        .background(Color.barBackground)
        .overlay(alignment: .top) { hairline }
    }
    
    var hairline: some View {
        Color.agraxEarthshade
            .frame(height: 1)
    }
    
    var cardDivider: some View {
        hairline
            .padding(.horizontal, 14)
    }
}

// Warm near-blacks from the mockup that ModelPaints doesn't include
private extension Color {
    static let feedBackground = Color.hexStringToColor(hex: "13100F")
    static let cardBackground = Color.hexStringToColor(hex: "1E1917")
    static let barBackground = Color.hexStringToColor(hex: "0F0D0C")
}

#Preview {
    FeedView()
}
