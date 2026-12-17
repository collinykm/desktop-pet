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
    var position: CGPoint = .zero
    

    private let walkSpeed: CGFloat = 40
    private var tickRate = 120.0
    private var idleTime: Double = 3
    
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
        let mouse = NSEvent.mouseLocation           // screen coords, origin BOTTOM-left
        let local = CGPoint(x: mouse.x - window.frame.minX,
                            y: window.frame.maxY - mouse.y) // flip to SwiftUI's top-left origin
        let petRect = CGRect(x: position.x - 40, y: position.y - 40, width: 80, height: 80)
        self.beingClicked = petRect.contains(local)
        window.ignoresMouseEvents = !self.beingClicked
        
        // probabilities: if idle, 50% chance of staying idle for another idleTime seconds, 50% of moving
        switch state {
        case .idle(let until):
            if Date.now < until {
                // not done waiting it out
                return
            } else {
                //finished waiting, choose next steps
                self.decideWhatToDo()
                
            }
            
            
        case .walking(let target):
            if pointsCloseEnough(p1: self.position, p2: target) {
                //after walking, it always rests
                self.state = .idle(until: Date.now.addingTimeInterval(idleTime))
            } else {
                let dx = target.x - position.x
                let dy = target.y - position.y
                let distance = (dx * dx + dy * dy).squareRoot()   // Pythagoras: how far away the target is
                
                let step = walkSpeed * CGFloat(1.0/tickRate)            // how far it can go this tick
                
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
        switch self.roll(probabilities: [3, 1], labels: ["idle", "walk"]) {
        case "idle":
            self.state = .idle(until: Date.now.addingTimeInterval(idleTime))
            
        case "walk":
            self.state = .walking(to: randomPoint())
            
        default:
            return
        }
        
        print("→ new state:", state)   // at the end of decideWhatToDo()
    }
    
    
    private func roll(probabilities: [Int], labels: [String]) -> String {
        let totalProb = probabilities.reduce(0, +)
        let diceRoll = Int.random(in: 1...totalProb)
        var runningSum = 0
        for i in 0..<probabilities.count{
            runningSum += probabilities[i]
            if diceRoll <= runningSum {
                return labels[i]
            }
        }
        return labels.last!
    }
    
    private func randomPoint() -> CGPoint {
        let width = Int(self.window.frame.width)
        let height = Int(self.window.frame.height)
        return CGPoint(x: Int.random(in: 30...(width - 30)), y: Int.random(in: 30...(height-30)))
        
    }
    
    private func pointsCloseEnough(p1: CGPoint, p2: CGPoint) -> Bool {
        let dx = abs(p1.x - p2.x)
        let dy = abs(p1.y - p2.y)
        return sqrt(dx*dx + dy*dy) < 10
    }
}
