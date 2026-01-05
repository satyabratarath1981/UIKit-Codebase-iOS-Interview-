//
//  ViewController.swift
//  AssertPreconditionAndFatalError
//
//  Created by Satyabrata Rath on 07/12/24.
//

import UIKit

//Imagine you’re working on an app that requires users to authenticate and then fetch their profile data.

//1. Using assert: Validate assumptions during development

struct User {
    let id: String
    let name: String
}

class AuthManager {
    var currentUser: User?

    func login(userID: String, userName: String) {
        currentUser = User(id: userID, name: userName)
        assert(currentUser != nil, "Login failed: currentUser should not be nil after login")
    }
}

//2. Using precondition: Ensure conditions are met even in production. If a developer mistakenly calls fetchUserProfile without a logged-in user, it will crash in both debug and release builds.

class ProfileManager {
    func fetchUserProfile(authManager: AuthManager) {
        precondition(authManager.currentUser != nil, "User must be logged in to fetch the profile")
        print("Fetching profile for \(authManager.currentUser!.name)")
    }
}

//3. Using fatalError: Handle unimplemented functionality

class SocialMediaManager {
    func fetchSocialMediaLinks(for user: User) {
        fatalError("fetchSocialMediaLinks(for:) is not implemented yet")
    }
}

// Combining All Three

class AppManager {
    private var authManager = AuthManager()
    private var profileManager = ProfileManager()

    func start() {
        // Debug-only checks during development
        assert(authManager.currentUser == nil, "App started with a logged-in user unexpectedly")

        // Login
        authManager.login(userID: "123", userName: "John")

        // Enforce precondition in production
        profileManager.fetchUserProfile(authManager: authManager)

        // Feature not yet implemented
        fatalError("Social media integration is coming soon!")
    }
}

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        //Combining All Three

        //1. Using assert: Validate assumptions during development
        // Example usage in debug mode:
        let authManager = AuthManager()
        authManager.login(userID: "123", userName: "John")  // Passes assert
        
        // 2. Using precondition: Ensure conditions are met even in production
        // Example usage in debug mode and release mode:
        let socialMediaManager = SocialMediaManager()
        socialMediaManager.fetchSocialMediaLinks(for: User(id: "123", name: "John"))
        // Crashes with: "fetchSocialMediaLinks(for:) is not implemented yet"
       
        // Usage:
        let appManager = AppManager()
        appManager.start()
    }
}

