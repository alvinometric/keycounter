//
//  PermissionManager.swift
//  keycounter
//
//  Created by Alvin on 01/02/2026.
//

import Cocoa
import ApplicationServices

class PermissionManager {
    static let shared = PermissionManager()
    
    func hasAccessibilityPermission() -> Bool {
        return CGPreflightListenEventAccess()
    }
    
    func requestAccessibilityPermission() {
        CGRequestListenEventAccess()
    }
}
