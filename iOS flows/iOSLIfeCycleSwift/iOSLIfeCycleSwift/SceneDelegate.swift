//
//  SceneDelegate.swift
//  iOSLIfeCycleSwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        window = UIWindow(windowScene: windowScene)
        let mainViewController = ViewController()
        window?.rootViewController = mainViewController
        window?.makeKeyAndVisible()
        AppDelegate.shared.mainViewController = mainViewController
    }
    
    func sceneDidBecomeActive(_ scene: UIScene) {
        AppDelegate.shared.logEvent("Scene Became Active")
    }
    
    func sceneWillResignActive(_ scene: UIScene) {
        AppDelegate.shared.logEvent("Scene Will Resign Active")
    }
    
    func sceneWillEnterForeground(_ scene: UIScene) {
        AppDelegate.shared.logEvent("Scene Will Enter Foreground")
    }
    
    func sceneDidEnterBackground(_ scene: UIScene) {
        AppDelegate.shared.logEvent("Scene Entered Background")
    }
}
