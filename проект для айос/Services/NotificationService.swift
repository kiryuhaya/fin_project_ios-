//
//  NotificationService.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import Foundation
import UserNotifications

final class NotificationService {
    
    static let shared = NotificationService()
    
    private init() {}
    
    func requestPermission() {
        
        let center = UNUserNotificationCenter.current()
        
        center.requestAuthorization(
            options: [.alert, .sound, .badge]
        ) { granted, error in
            
            DispatchQueue.main.async {
                
                if granted {
                    print("Уведомления разрешены")
                } else {
                    print("Уведомления запрещены")
                }
                
                if let error = error {
                    print(error.localizedDescription)
                }
            }
        }
    }
    
    func scheduleNotification(movieTitle: String) {
        
        let content = UNMutableNotificationContent()
        
        content.title = "FilmToday"
        content.body = "Не забудь посмотреть: \(movieTitle)"
        content.sound = .default
        
        //5 секунд
        
        let trigger = UNTimeIntervalNotificationTrigger(
            timeInterval: 5,
            repeats: false
        )
        
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger
        )
        
        UNUserNotificationCenter.current().add(request) { error in
            
            if let error = error {
                print("Ошибка уведомления:")
                print(error.localizedDescription)
            } else {
                print("Уведомление создано")
            }
        }
    }
}
