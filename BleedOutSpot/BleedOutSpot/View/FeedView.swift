//
//  FeedView.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import SwiftUI
import ModelPaints
import MapKit

struct FeedView: View {
    @State var viewModel: FeedViewModel = FeedViewModel()
    @State var selectedPost: Post?
    @State var selectedThread: Post?
    @Environment(Router.self) var router
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 20) {
                ForEach(viewModel.allPosts, id: \.self) { post in
                    card(post: post)
                }
            }
            .padding(16)
        }
        .background(Color.feedBackground)
        .safeAreaInset(edge: .top, spacing: 0) { header }
        .safeAreaInset(edge: .bottom, spacing: 0) { bottomBar }
        .fontDesign(.serif)
        .sheet(item: $selectedPost) { post in
            LocationSheet(name: post.location,
                          coordinate: CLLocationCoordinate2D(latitude: 47.6205, longitude: -122.3493))
        }
    }
    
    var header: some View {
        VStack(spacing: 2) {
            Text(.appTitle)
                .font(.largeTitle.bold())
                .foregroundStyle(Color.screamingSkull)
            
            Text(.appSubtitle)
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
        var postedString: String {
            return "\(post.postedAt.formatted(date: .abbreviated, time: .shortened))"
        }
        
        return VStack(alignment: .leading, spacing: 0) {
            // Header
            HStack(spacing: 12) {
                Button {
                    router.push(.profile)
                } label: {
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
                        
                        Text(.fellAt(postedAt: postedString))
                            .font(.footnote)
                            .foregroundStyle(Color.zandriDust)
                    }
                }
                .accessibilityIdentifier(Accessibility.Feed.authorButton)
            }
            .padding(14)
            
            // Image: the clear color sets the size, so the photo can't stretch the card
            Button {
                router.push(.post)
            } label: {
                Color.clear
                    .frame(height: 220)
                    .overlay {
                        Image("sample_1")
                            .resizable()
                            .scaledToFill()
                            .allowsHitTesting(false)
                    }
                    .clipped()
                    .padding(.horizontal, 6)
            }
            .accessibilityIdentifier(Accessibility.Feed.photoButton)
            
            // Cause
            if let cause = post.causeOfDeath {
                VStack(alignment: .leading, spacing: 8) {
                    Text(.causeOfDeath)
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
                    selectedPost = post
                    print("button tapped")
                } label: {
                    Text(post.location)
                        .font(.subheadline)
                        .foregroundStyle(Color.screamingSkull)
                        .underline()
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }
                .accessibilityIdentifier(Accessibility.Feed.locationButton)
            }
            .padding(14)
            
            cardDivider
            
            Button {
                // TODO: set up a flag in PostView that responds to a value from the enum. That way i can set the state of this page on init
                router.push(.post)
            } label: {
                // Comments
                HStack(spacing: 12) {
                    Image(systemName: "bubble.left")
                    
                    Text(.whisper(count: post.comments.count))
                }
                .font(.subheadline)
                .foregroundStyle(Color.zandriDust)
                .padding(14)
            }
            .accessibilityIdentifier(Accessibility.Feed.commentsButton)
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
            Button(.chronicleFeedTab) { }
                .foregroundStyle(Color.tallarnSand)
                .frame(maxWidth: .infinity)
            
            Button {
                router.push(.newPost)
            } label: {
                Image(systemName: "plus")
                    .font(.title2.bold())
                    .foregroundStyle(Color.screamingSkull)
                    .frame(width: 60, height: 60)
                    .background(Color.khorneRed, in: .circle)
                    .overlay(Circle().stroke(Color.tallarnSand, lineWidth: 2))
            }
            .accessibilityIdentifier(Accessibility.Feed.newPostButton)
            
            Button {
                router.push(.profile)
            } label: {
                Text(.profileButton)
            }
            .accessibilityIdentifier(Accessibility.Feed.profileButton)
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

#Preview {
    FeedView()
}
