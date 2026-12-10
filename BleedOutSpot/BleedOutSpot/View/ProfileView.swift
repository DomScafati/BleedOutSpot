//
//  ProfileView.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import SwiftUI
import ModelPaints

struct ProfileView: View {
    @State private var viewModel: ProfileViewModel
    @Environment(\.dismiss) private var dismiss
    @Environment(\.isPresented) private var isPresented

    private let columns = [GridItem(.flexible(), spacing: 12),
                           GridItem(.flexible(), spacing: 12)]

    init(user: User) {
        _viewModel = State(initialValue: ProfileViewModel(user: user))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                profileHeader
                Hairline()
                postGrid
            }
        }
        .background(Color.feedBackground)
        .safeAreaInset(edge: .top, spacing: 0) { backBar }
        .fontDesign(.serif)
        .toolbar(.hidden, for: .navigationBar)
    }

    var backBar: some View {
        HStack {
            if isPresented {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(Color.screamingSkull)
                        .frame(width: 44, height: 44)
                }
                .accessibilityIdentifier(Accessibility.Profile.backButton)
            }

            Spacer()
        }
        .frame(height: 44)
        .padding(.horizontal, 8)
        .background(Color.feedBackground)
    }

    var profileHeader: some View {
        VStack(spacing: 8) {
            // Avatar, with a gold double ring
            Image("sample_2")
                .resizable()
                .scaledToFill()
                .frame(width: 88, height: 88)
                .clipShape(.circle)
                .padding(5)
                .overlay(Circle().stroke(Color.tallarnSand, lineWidth: 2))
                .overlay(Circle().inset(by: 5).stroke(Color.tallarnSand.opacity(0.6), lineWidth: 1))
                .padding(.bottom, 8)

            Text(viewModel.user.name)
                .font(.title.bold())
                .foregroundStyle(Color.screamingSkull)

            Text("Wandering since \(viewModel.user.userCreated, format: .dateTime.month(.wide).year())")
                .font(.footnote)
                .foregroundStyle(Color.zandriDust)

            Text("^[\(viewModel.posts.count) death](inflect: true) recorded")
                .textCase(.uppercase)
                .font(.caption.bold())
                .tracking(2)
                .foregroundStyle(Color.tallarnSand)
        }
        .frame(maxWidth: .infinity)
        .padding(.bottom, 20)
    }

    var postGrid: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(viewModel.posts) { post in
                tombstone(post: post)
            }
        }
        .padding(16)
    }

    func tombstone(post: Post) -> some View {
        let outerArch = UnevenRoundedRectangle(topLeadingRadius: 100,
                                               bottomLeadingRadius: 4,
                                               bottomTrailingRadius: 4,
                                               topTrailingRadius: 100,
                                               style: .circular)
        let innerArch = UnevenRoundedRectangle(topLeadingRadius: 96,
                                               topTrailingRadius: 96,
                                               style: .circular)

        return NavigationLink {
            PostView(post: post, navigateToComments: false)
        } label: {
            VStack(alignment: .leading, spacing: 0) {
                // The clear color sets the size, so the photo can't stretch the card
                Color.clear
                    .aspectRatio(1.15, contentMode: .fit)
                    .overlay {
                        Image("sample_1")
                            .resizable()
                            .scaledToFill()
                            .allowsHitTesting(false)
                    }
                    .clipShape(innerArch)
                    .padding([.horizontal, .top], 4)

                Text(post.location)
                    .font(.footnote)
                    .foregroundStyle(Color.screamingSkull)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .padding(10)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.cardBackground, in: outerArch)
            .overlay { outerArch.stroke(Color.tallarnSand.opacity(0.4), lineWidth: 1) }
            .contentShape(outerArch)
        }
        .accessibilityIdentifier(Accessibility.Profile.postButton)
    }
}

#Preview {
    NavigationStack {
        ProfileView(user: User.sampleUsers[0])
    }
}
