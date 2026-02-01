//
//  KeystrokeMonitor.swift
//  keycounter
//
//  Created by Alvin on 01/02/2026.
//

import Cocoa
import ApplicationServices

class KeystrokeMonitor {
    private var eventTap: CFMachPort?
    private var runLoopSource: CFRunLoopSource?
    
    private(set) var dailyCount: Int = 0
    private(set) var totalCount: Int = 0
    private var lastResetDate: Date?
    
    var onUpdate: ((Int, Int) -> Void)?
    
    private let dailyCountKey = "dailyCount"
    private let totalCountKey = "totalCount"
    private let lastResetDateKey = "lastResetDate"
    
    init() {
        loadCounts()
        checkDateReset()
    }
    
    func start() {
        let eventMask = (1 << CGEventType.keyDown.rawValue)
        
        guard let eventTap = CGEvent.tapCreate(
            tap: .cgSessionEventTap,
            place: .headInsertEventTap,
            options: .defaultTap,
            eventsOfInterest: CGEventMask(eventMask),
            callback: { (proxy, type, event, refcon) -> Unmanaged<CGEvent>? in
                let monitor = Unmanaged<KeystrokeMonitor>.fromOpaque(refcon!).takeUnretainedValue()
                monitor.handleKeyEvent()
                return Unmanaged.passUnretained(event)
            },
            userInfo: Unmanaged.passUnretained(self).toOpaque()
        ) else {
            print("Failed to create event tap")
            return
        }
        
        self.eventTap = eventTap
        runLoopSource = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, eventTap, 0)
        CFRunLoopAddSource(CFRunLoopGetCurrent(), runLoopSource, .commonModes)
        CGEvent.tapEnable(tap: eventTap, enable: true)
    }
    
    func stop() {
        if let eventTap = eventTap {
            CGEvent.tapEnable(tap: eventTap, enable: false)
            CFRunLoopRemoveSource(CFRunLoopGetCurrent(), runLoopSource, .commonModes)
        }
    }
    
    private func handleKeyEvent() {
        checkDateReset()
        
        dailyCount += 1
        totalCount += 1
        
        saveCounts()
        onUpdate?(dailyCount, totalCount)
    }
    
    func resetDaily() {
        dailyCount = 0
        lastResetDate = Date()
        saveCounts()
        onUpdate?(dailyCount, totalCount)
    }
    
    private func checkDateReset() {
        let calendar = Calendar.current
        let now = Date()
        
        if let lastReset = lastResetDate {
            if !calendar.isDate(lastReset, inSameDayAs: now) {
                dailyCount = 0
                lastResetDate = now
                saveCounts()
            }
        } else {
            lastResetDate = now
            saveCounts()
        }
    }
    
    private func loadCounts() {
        let defaults = UserDefaults.standard
        dailyCount = defaults.integer(forKey: dailyCountKey)
        totalCount = defaults.integer(forKey: totalCountKey)
        
        if let savedDate = defaults.object(forKey: lastResetDateKey) as? Date {
            lastResetDate = savedDate
        }
    }
    
    private func saveCounts() {
        let defaults = UserDefaults.standard
        defaults.set(dailyCount, forKey: dailyCountKey)
        defaults.set(totalCount, forKey: totalCountKey)
        
        if let date = lastResetDate {
            defaults.set(date, forKey: lastResetDateKey)
        }
    }
    
    deinit {
        stop()
    }
}
