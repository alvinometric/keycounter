//
//  PermissionView.swift
//  keycounter
//
//  Created by Alvin on 01/02/2026.
//

import SwiftUI

struct PermissionView: View {
    @EnvironmentObject var counterState: CounterState
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "hand.raised.fill")
                .font(.system(size: 60))
                .foregroundColor(.orange)
            
            Text("Input Monitoring Permission Required")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("This app needs to monitor keyboard input to count your keystrokes.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)
            
            Button("Grant Permission") {
                requestPermission()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            
            Button("Open System Settings") {
                openSystemSettings()
            }
            .buttonStyle(.bordered)
            
            Button("Check Again") {
                checkPermission()
            }
            .buttonStyle(.bordered)
        }
        .padding(40)
        .frame(width: 400, height: 350)
    }
    
    func requestPermission() {
        PermissionManager.shared.requestAccessibilityPermission()
    }
    
    func openSystemSettings() {
        let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_ListenEvent")!
        NSWorkspace.shared.open(url)
    }
    
    func checkPermission() {
        counterState.checkPermission()
    }
}
