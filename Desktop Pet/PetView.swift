//
//  PetView.swift
//  Desktop Pet
//
//  Created by Collin Yang on 2026-11-27.
//

import Foundation
import SwiftUI

struct PetView: View {
    @GestureState var isDraggingWindow = false
    
    var dragWindow: some Gesture {
        WindowDragGesture()
                    .updating($isDraggingWindow) { _, state, _ in
                        state = true
                    }
    }
    
    
    var body: some View {
        Image("claude-bot")
            .resizable()
            .scaledToFit()
            .frame(width: 100, height: 100)
            .gesture(dragWindow)

        

    }
    
    
}
