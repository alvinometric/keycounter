//
//  keycounterApp.swift
//  keycounter
//
//  Created by Alvin on 01/02/2026.
//

import SwiftUI
import Combine

@main
struct keycounterApp: App {
    @StateObject private var counterState = CounterState()
    
    var body: some Scene {
        MenuBarExtra {
            if counterState.hasPermission {
                MainView()
                    .environmentObject(counterState)
            } else {
                PermissionView()
                    .environmentObject(counterState)
            }
        } label: {
            HStack(spacing: 4) {
                Image(systemName: "flame.fill")
                Text("\(counterState.dailyCount)")
            }
        }
        .menuBarExtraStyle(.window)
    }
}

class CounterState: ObservableObject {
    @Published var dailyCount: Int = 0
    @Published var totalCount: Int = 0
    @Published var hasPermission: Bool = false
    
    private var keystrokeMonitor: KeystrokeMonitor?
    
    init() {
        checkPermission()
    }
    
    func checkPermission() {
        hasPermission = PermissionManager.shared.hasAccessibilityPermission()
        
        if hasPermission {
            startMonitoring()
        }
    }
    
    func startMonitoring() {
        keystrokeMonitor = KeystrokeMonitor()
        keystrokeMonitor?.onUpdate = { [weak self] daily, total in
            DispatchQueue.main.async {
                self?.dailyCount = daily
                self?.totalCount = total
            }
        }
        keystrokeMonitor?.start()
        
        dailyCount = keystrokeMonitor?.dailyCount ?? 0
        totalCount = keystrokeMonitor?.totalCount ?? 0
    }
    
    func resetDaily() {
        keystrokeMonitor?.resetDaily()
    }
}
