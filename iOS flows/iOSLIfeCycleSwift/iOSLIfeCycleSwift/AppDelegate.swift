//
//  AppDelegate.swift
//  iOSLIfeCycleSwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?
    static var shared: AppDelegate {
        return UIApplication.shared.delegate as! AppDelegate
    }
    var mainViewController: ViewController?
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        window = UIWindow(frame: UIScreen.main.bounds)
        mainViewController = ViewController()
        window?.rootViewController = mainViewController
        window?.makeKeyAndVisible()
        logEvent("App Launched")
        return true
    }
    
    func applicationWillResignActive(_ application: UIApplication) {
        logEvent("App Will Resign Active")
    }
    
    func applicationDidEnterBackground(_ application: UIApplication) {
        logEvent("App Entered Background")
    }
    
    func applicationWillEnterForeground(_ application: UIApplication) {
        logEvent("App Will Enter Foreground")
    }
    
    func applicationDidBecomeActive(_ application: UIApplication) {
        logEvent("App Became Active")
    }
    
    func applicationWillTerminate(_ application: UIApplication) {
        logEvent("App Will Terminate")
    }
    
    func logEvent(_ event: String) {
        DispatchQueue.main.async {
            self.mainViewController?.logEvent(event)
        }
    }
}


