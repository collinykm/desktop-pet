//
//  PetController.swift
//  Desktop Pet
//
//  Created by Collin Yang on 2026-11-27.
//

import Foundation
import AppKit

@Observable
class PetController {
    private let window: NSWindow
    var state: PetState = .idle(until: Date())
    var imageName = "idle_0"
    var position: CGPoint = .zero
    

    private let walkSpeed: CGFloat = 40
    private let acceleration: CGFloat = 60
    var speed: CGFloat = 0
    private var tickRate = 120.0
    private var idleTime: Double = 3
    private var tickCount = 0
    private var lastAnimationTime = Date.now
    
    private var beingClicked = false
    
    init(window: NSWindow) {
        self.window = window
        self.position = CGPoint(x: window.frame.midX, y: window.frame.midY)
        self.startMovement()
        
    }
    
    private func startMovement() {
        let timer = Timer(timeInterval: 1.0 / tickRate, repeats: true) { [weak self] _ in
            self?.tick()
        }
        RunLoop.main.add(timer, forMode: .common)
    }
    
    private func tick() {
        self.tickCount += 1
        
        if let (name, time) = animate(lastAnimationTime: self.lastAnimationTime, state: self.state) { self.imageName = name; self.lastAnimationTime = time }
        
        let mouse = NSEvent.mouseLocation           // screen coords, origin BOTTOM-left
        let local = CGPoint(x: mouse.x - window.frame.minX,
                            y: window.frame.maxY - mouse.y) // flip to SwiftUI's top-left origin
        let petRect = CGRect(x: position.x - 40, y: position.y - 40, width: 80, height: 80)
        self.beingClicked = petRect.contains(local)
        window.ignoresMouseEvents = !self.beingClicked
        
        // probabilities: if idle, 50% chance of staying idle for another idleTime seconds, 50% of moving
        switch self.state {
        case .idle(let until):
            if Date.now < until {
                // not done waiting it out
                return
            } else {
                //finished waiting, choose next steps
                self.decideWhatToDo()
                
            }
        case .clicked: return
            
            
        case .walking(let target):
            if pointsCloseEnough(p1: self.position, p2: target) {
                self.state = .idle(until: Date.now.addingTimeInterval(idleTime))
                self.speed = 0
            } else {
                let dx = target.x - position.x
                let dy = target.y - position.y
                let dt = CGFloat(1/tickRate)
                let distance = (dx * dx + dy * dy).squareRoot()   // Pythagoras: how far away the target is
                
                let breakingDistance = self.speed * self.speed / (2 * acceleration)
                if distance <= breakingDistance {
                    self.speed = max(self.speed - self.acceleration * dt, 8)
                } else {
                    self.speed = min(walkSpeed, self.speed + self.acceleration * dt)
                }
                print(self.speed)
                let step = self.speed * dt            // how far it can go this tick
                
                if distance <= step {
                    position = target           // close enough: snap to target, then roll the dice
                } else {
                    position.x += dx / distance * step
                    position.y += dy / distance * step
                }
            }
        }
        
    }
    
    func decideWhatToDo() {
        switch roll(probabilities: [1, 1], labels: ["idle", "walk"]) {
        case "idle":
            self.state = .idle(until: Date.now.addingTimeInterval(idleTime))
            
        case "walk":
            self.state = .walking(to: randomPoint(self.window))
            
        default:
            return
        }
        
        print("→ new state:", state)   // at the end of decideWhatToDo()
    }
    
    
}
