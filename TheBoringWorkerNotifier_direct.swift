//
//  TheBoringWorkerNotifier.swift
//  boringNotch
//
//  Created locally to replace missing dependency
//

import Foundation

/// Helper class for inter-process notifications
public class TheBoringWorkerNotifier {
    // Notification names
    public let micStatusNotification = Notification.Name("com.theboringteam.boringNotch.micStatus")
    public let sneakPeakNotification = Notification.Name("com.theboringteam.boringNotch.sneakPeak")
    public let toggleHudReplacementNotification = Notification.Name("com.theboringteam.boringNotch.toggleHudReplacement")
    public let toggleMicNotification = Notification.Name("com.theboringteam.boringNotch.toggleMic")
    
    public init() {}
    
    /// Setup an observer for a notification
    /// - Parameters:
    ///   - notification: The notification name to observe
    ///   - handler: The handler to call when notification is received
    public func setupObserver(notification: Notification.Name, handler: @escaping (Notification) -> Void) {
        NotificationCenter.default.addObserver(
            forName: notification,
            object: nil,
            queue: .main,
            using: handler
        )
    }
    
    /// Post a notification
    /// - Parameters:
    ///   - name: The notification name
    ///   - userInfo: Optional user info dictionary
    public func postNotification(name: Notification.Name, userInfo: [AnyHashable: Any]?) {
        NotificationCenter.default.post(
            name: name,
            object: nil,
            userInfo: userInfo
        )
    }
}