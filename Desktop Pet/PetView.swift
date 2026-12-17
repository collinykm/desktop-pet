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
    var controller: PetController
    
    var body: some View {
        Image("claude-bot")
            .resizable()
            .scaledToFit()
            .frame(width: 80, height: 80)
            .gesture(dragWindow)
            .position(controller.position)

        

    }
    
    
}
