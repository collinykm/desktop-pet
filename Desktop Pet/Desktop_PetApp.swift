//
//  Desktop_PetApp.swift
//  Desktop Pet
//
//  Created by Collin Yang on 2026-11-27.
//

import SwiftUI

@main
struct Desktop_PetApp: App {
    
    @NSApplicationDelegateAdaptor(AppDelegate.self)
    var appDelegate
    
    var body: some Scene {
        MenuBarExtra("Desktop Pet", systemImage: "pawprint") {
            Button("Quit") {NSApplication.shared.terminate(nil)}
        }
    }
    
    
}

class AppDelegate: NSObject, NSApplicationDelegate {
    var window: NSWindow!
    func applicationDidFinishLaunching(_ notification: Notification) {
        window = NSWindow(
            contentRect: NSRect(x: 200, y:200, width: 300, height: 300),
            styleMask: [.borderless,],
            backing: .buffered,
            defer: false
        )
        window.isOpaque = false
        window.backgroundColor = .clear
        window.level = .floating
        let hostingView = NSHostingView(rootView: PetView())
        window.contentView = hostingView
        
        window.makeKeyAndOrderFront(nil)
        
    }
}



