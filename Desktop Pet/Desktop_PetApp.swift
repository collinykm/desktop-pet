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
    var petController: PetController?
    func applicationDidFinishLaunching(_ notification: Notification) {
        let screen = NSScreen.main!
        window = NSWindow(
            contentRect: screen.frame,
            styleMask: [.borderless,],
            backing: .buffered,
            defer: false
        )
        window.ignoresMouseEvents = true
        window.hasShadow = false
        window.isOpaque = false
        window.backgroundColor = .clear
        window.level = .floating
        
        petController = PetController(window: window)
        
        let hostingView = NSHostingView(rootView: PetView(controller: petController!))
        window.contentView = hostingView
        window.makeKeyAndOrderFront(nil)
        
       
        
    }
}



