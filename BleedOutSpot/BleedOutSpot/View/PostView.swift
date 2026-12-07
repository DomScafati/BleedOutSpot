//
//  PostView.swift
//  BleedOutSpot
//
//  Created by Dom S on 12/3/26.
//

import SwiftUI
import ModelPaints

struct PostView: View {
    // Hard-coded draft data, to be replaced by a Post
    private let userName = "morwen_ashfall"
    private let postedAt = "26 Nov 2026 at 11:42 PM"
    private let cause = "Challenged the stairs after leg day"
    private let location = "The Weeping Stairwell"
    private let whispers: [(name: String, time: String, message: String)] = [
        ("gregor.the.tired", "11:48 PM", "A brave soul. The elevator was right there."),
        ("sister_vell", "11:56 PM", "I lit a candle on the third landing."),
        ("oddric", "12:10 AM", "Can I have your boots?")
    ]

    @State private var draft = ""
    @State private var hasScrolled = false
    private let navigateToComments: Bool
    @Environment(\.dismiss) private var dismiss
    @Environment(Router.self) private var router

    init(navigateToComments: Bool) {
        self.navigateToComments = navigateToComments
    }
    
    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    author
                    photo
                    details
                    hairline
                    comments
                        .id("comments")
                }
            }
            .task {
                guard navigateToComments, !hasScrolled else { return }
                hasScrolled = true
                try? await Task.sleep(for: .milliseconds(400))
                withAnimation(.easeInOut(duration: 0.5)) {
                    proxy.scrollTo("comments", anchor: .top)
                }
            }
        }
        .background(Color.feedBackground)
        .safeAreaInset(edge: .top, spacing: 0) { header }
        .safeAreaInset(edge: .bottom, spacing: 0) { inputBar }
        .fontDesign(.serif)
        .toolbar(.hidden, for: .navigationBar)
    }

    var header: some View {
        Text("The Fallen")
            .font(.title.bold())
            .foregroundStyle(Color.screamingSkull)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .overlay(alignment: .leading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(Color.screamingSkull)
                        .frame(width: 44, height: 44)
                }
                .accessibilityIdentifier(Accessibility.Post.backButton)
                .padding(.leading, 8)
            }
            .background(Color.barBackground)
            .overlay(alignment: .bottom) { hairline }
    }

    var author: some View {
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
                    Text(userName)
                        .font(.headline)
                        .foregroundStyle(Color.screamingSkull)
            }

                Text(.fellAt(postedAt: postedAt))
                    .font(.footnote)
                    .foregroundStyle(Color.zandriDust)
            }
            .accessibilityIdentifier(Accessibility.Post.authorButton)
        }
        .padding(16)
    }

    var photo: some View {
        // The clear color sets the size, so the photo can't stretch the page
        Color.clear
            .frame(height: 300)
            .overlay {
                Image("sample_1")
                    .resizable()
                    .scaledToFill()
                    .allowsHitTesting(false)
            }
            .clipped()
    }

    var details: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(.causeOfDeath)
                .font(.caption)
                .tracking(2)
                .foregroundStyle(Color.tallarnSand)

            Text(cause)
                .font(.title3)
                .italic()
                .foregroundStyle(Color.screamingSkull)

            HStack(spacing: 12) {
                Image(systemName: "mappin.and.ellipse")
                    .foregroundStyle(Color.wazdakkaRed)

                Text(location)
                    .font(.subheadline)
                    .foregroundStyle(Color.screamingSkull)
                    .underline()
                    .lineLimit(1)
            }
            .padding(.top, 16)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 20)
    }

    var comments: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("WHISPERS (\(whispers.count))")
                .font(.subheadline.bold())
                .tracking(2)
                .foregroundStyle(Color.tallarnSand)

            ForEach(whispers, id: \.name) { whisper in
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(whisper.name)
                            .font(.subheadline.bold())
                            .foregroundStyle(Color.screamingSkull)

                        Spacer()

                        Text(whisper.time)
                            .font(.footnote)
                            .foregroundStyle(Color.zandriDust)
                    }

                    Text(whisper.message)
                        .font(.body)
                        .foregroundStyle(Color.screamingSkull)
                }
            }
        }
        .padding(16)
        .padding(.top, 4)
    }

    var inputBar: some View {
        HStack(spacing: 12) {
            TextField("", text: $draft,
                      prompt: Text("Leave a whisper…").foregroundStyle(Color.zandriDust))
                .foregroundStyle(Color.screamingSkull)
                .padding(.horizontal, 14)
                .frame(height: 52)
                .background(Color.cardBackground, in: .rect(cornerRadius: 4))
                .overlay {
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(Color.agraxEarthshade, lineWidth: 1)
                }

            Button {
                draft = ""
            } label: {
                Text("SEND")
                    .font(.subheadline.bold())
                    .tracking(1)
                    .foregroundStyle(Color.screamingSkull)
                    .frame(width: 88, height: 52)
                    .background(Color.khorneRed, in: .rect(cornerRadius: 4))
                    .overlay {
                        RoundedRectangle(cornerRadius: 4)
                            .stroke(Color.tallarnSand.opacity(0.6), lineWidth: 1)
                    }
            }
        }
        .padding(16)
        .background(Color.barBackground)
        .overlay(alignment: .top) { hairline }
    }

    var hairline: some View {
        Color.agraxEarthshade
            .frame(height: 1)
    }
}

#Preview {
    NavigationStack {
        PostView(navigateToComments: false)
    }
}
