//
//  Accessibility.swift
//  BleedOutSpot
//

/// Accessibility identifiers, grouped by screen.
/// These are for UI tests to find elements; they aren't read aloud or localized.
enum Accessibility {
    enum Feed {
        // Repeated once per post card
        static let authorButton = "feed.authorButton"
        static let photoButton = "feed.photoButton"
        static let locationButton = "feed.locationButton"
        static let commentsButton = "feed.commentsButton"

        // Floating button
        static let newPostButton = "feed.newPostButton"
    }

    enum TabBar {
        static let feed = "tabBar.feed"
        static let profile = "tabBar.profile"
        static let settings = "tabBar.settings"
    }

    enum Post {
        static let backButton = "post.backButton"
        static let authorButton = "post.authorButton"
        static let comments = "post.comments"
        static let commentField = "post.commentField"
        static let sendButton = "post.sendButton"
    }

    enum NewPost {
        static let cancelButton = "newPost.cancelButton"
        static let imagePicker = "newPost.imagePicker"
        static let locationField = "newPost.locationField"
        static let causeField = "newPost.causeField"
        static let fateButton = "newPost.fateButton"
        static let recordButton = "newPost.recordButton"
    }

    enum Profile {
        static let backButton = "profile.backButton"
        // Repeated once per post
        static let postButton = "profile.postButton"
    }

    enum Login {
        static let nameField = "login.nameField"
        static let emailField = "login.emailField"
        static let createButton = "login.createButton"
        static let passwordField = "login.passwordField"
        static let switchModeButton = "login.switchModeButton"
    }

    enum Settings {
        static let logOutButton = "settings.logOutButton"
    }

    enum LocationSheet {
        static let closeButton = "locationSheet.closeButton"
        static let openInMapsButton = "locationSheet.openInMapsButton"
    }
}
