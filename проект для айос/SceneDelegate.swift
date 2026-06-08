//
//  SceneDelegate.swift
//  проект для айос
//
//  Created by kirill on 05.05.2026.
//

import UIKit
import UserNotifications

class SceneDelegate: UIResponder,
                     UIWindowSceneDelegate,
                     UNUserNotificationCenterDelegate {

    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        
        guard let windowScene = (scene as? UIWindowScene) else {
            return
        }
        
        let window = UIWindow(windowScene: windowScene)
        
        let navController = UINavigationController(
            rootViewController: StartViewController()
        )
        
        window.rootViewController = navController
        
        self.window = window
        
        window.makeKeyAndVisible()
        
        UNUserNotificationCenter.current().delegate = self
        
        NotificationService.shared.requestPermission()
    }
    
    
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler:
        @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        
        completionHandler([
            .banner,
            .sound
        ])
    }
}
