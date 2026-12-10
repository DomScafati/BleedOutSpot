//
//  NewPostView.swift
//  BleedOutSpot
//
//  Created by Dom S on 12/3/26.
//

import SwiftUI
import ModelPaints

struct NewPostView: View {
    // Hard-coded draft data, to be replaced by the user's location
    private let coordinatesPlaceholder = "47.6205° N, 122.3493° W"
    private let fatedCauses = [
        "Challenged the stairs after leg day",
        "Trusted the wet floor sign was a suggestion",
        "Tried to pet the goose",
        "Ate the gas station sushi"
    ]

    @State private var locationName = ""
    @State private var cause = ""
    @Environment(\.dismiss) private var dismiss
    @Environment(Session.self) private var session
    private let onSave: (Post) -> Void

    init(onSave: @escaping (Post) -> Void) {
        self.onSave = onSave
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                imagePicker

                locationSection
                    .padding(.top, 24)

                causeSection
                    .padding(.top, 20)

                timeOfDeathRow
                    .padding(.top, 24)
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(Color.feedBackground)
        .safeAreaInset(edge: .top, spacing: 0) { header }
        .safeAreaInset(edge: .bottom, spacing: 0) { recordButton }
        .fontDesign(.serif)
    }

    var header: some View {
        Text("Mark Your Spot")
            .font(.title.bold())
            .foregroundStyle(Color.screamingSkull)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .overlay(alignment: .leading) {
                Button("Cancel") {
                    dismiss()
                }
                .foregroundStyle(Color.screamingSkull)
                .padding(.leading, 20)
                .accessibilityIdentifier(Accessibility.NewPost.cancelButton)
            }
            .background(Color.barBackground)
            .overlay(alignment: .bottom) { Hairline() }
    }

    var imagePicker: some View {
        // Arched top like a tombstone, square-ish bottom
        let arch = UnevenRoundedRectangle(topLeadingRadius: 140,
                                          bottomLeadingRadius: 4,
                                          bottomTrailingRadius: 4,
                                          topTrailingRadius: 140)

        return Button {
            // TODO: present a PhotosPicker
        } label: {
            VStack(spacing: 14) {
                Image(systemName: "camera")
                    .font(.largeTitle)
                    .foregroundStyle(Color.tallarnSand)

                Text("Add an image")
                    .font(.headline.weight(.regular))
                    .foregroundStyle(Color.screamingSkull)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 280)
            .background(Color.cardBackground, in: arch)
            .overlay {
                arch.stroke(Color.tallarnSand.opacity(0.7),
                            style: StrokeStyle(lineWidth: 1.5, dash: [4, 3]))
            }
            .contentShape(arch)
        }
    }

    var locationSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            fieldLabel("LOCATION NAME")

            TextField("", text: $locationName,
                      prompt: Text(coordinatesPlaceholder).foregroundStyle(Color.zandriDust))
                .modifier(InputFieldStyle())

            fieldHint("Leave blank to use your coordinates.")
        }
    }

    var causeSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            fieldLabel("CAUSE OF DEATH")

            HStack(spacing: 12) {
                TextField("", text: $cause,
                          prompt: Text("How did you fall?").foregroundStyle(Color.zandriDust))
                    .modifier(InputFieldStyle())

                Button {
                    cause = fatedCauses.randomElement() ?? ""
                } label: {
                    // A d20: triangle inside a hexagon
                    Image(systemName: "hexagon")
                        .font(.title2)
                        .overlay {
                            Image(systemName: "triangle")
                                .font(.caption2.bold())
                        }
                        .foregroundStyle(Color.tallarnSand)
                        .frame(width: 52, height: 52)
                        .overlay {
                            RoundedRectangle(cornerRadius: 4)
                                .stroke(Color.tallarnSand.opacity(0.7), lineWidth: 1)
                        }
                }
            }

            fieldHint("Leave blank and fate will choose.")
        }
    }

    var timeOfDeathRow: some View {
        VStack(spacing: 0) {
            Hairline()

            HStack {
                fieldLabel("TIME OF DEATH")

                Spacer()

                Text("Sealed when you post")
                    .font(.subheadline)
                    .foregroundStyle(Color.screamingSkull)
            }
            .padding(.vertical, 18)

            Hairline()
        }
    }

    var recordButton: some View {
        Button {
            guard let user = session.currentUser else { return }
            let post = Post(id: UUID(),
                            user: user,
                            postedAt: Date(),
                            imageURL: URL(fileURLWithPath: ""),
                            location: locationName.isEmpty ? coordinatesPlaceholder : locationName,
                            causeOfDeath: cause.isEmpty ? fatedCauses.randomElement() : cause,
                            comments: [])
            onSave(post)
            dismiss()
        } label: {
            Text("RECORD MY DEATH")
                .font(.headline.bold())
                .tracking(2)
                .foregroundStyle(Color.screamingSkull)
                .frame(maxWidth: .infinity, minHeight: 56)
                .background(Color.khorneRed, in: .rect(cornerRadius: 4))
                .overlay {
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(Color.tallarnSand, lineWidth: 2)
                }
        }
        .accessibilityIdentifier(Accessibility.NewPost.recordButton)
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(Color.feedBackground)
    }

    func fieldLabel(_ text: LocalizedStringKey) -> some View {
        Text(text)
            .font(.caption.bold())
            .tracking(2)
            .foregroundStyle(Color.tallarnSand)
    }

    func fieldHint(_ text: LocalizedStringKey) -> some View {
        Text(text)
            .font(.footnote)
            .foregroundStyle(Color.zandriDust)
    }
}

struct InputFieldStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .foregroundStyle(Color.screamingSkull)
            .padding(.horizontal, 16)
            .frame(height: 52)
            .background(Color.cardBackground, in: .rect(cornerRadius: 4))
            .overlay {
                RoundedRectangle(cornerRadius: 4)
                    .stroke(Color.agraxEarthshade, lineWidth: 1)
            }
    }
}

#Preview {
    NewPostView { _ in }
}
