//
//  MainView.swift
//  keycounter
//
//  Created by Alvin on 01/02/2026.
//

import SwiftUI

struct MainView: View {
    @EnvironmentObject var counterState: CounterState
    
    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "keyboard")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            
            Text("Keystroke Counter")
                .font(.title)
                .fontWeight(.bold)
            
            VStack(spacing: 15) {
                HStack {
                    Text("Today:")
                        .font(.title2)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text("\(counterState.dailyCount)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                }
                
                Divider()
                
                HStack {
                    Text("Total:")
                        .font(.title2)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text("\(counterState.totalCount)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.green)
                }
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)
        }
        .padding(40)
        .frame(width: 350)
    }
}
