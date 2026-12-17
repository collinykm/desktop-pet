//
//  PetView.swift
//  Desktop Pet
//
//  Created by Collin Yang on 2026-11-27.
//

import Foundation
import SwiftUI

struct PetView: View {
    var controller: PetController
    
    @State private var dragStart: CGPoint?

    
    var body: some View {
        Image(controller.imageName)
            .resizable()
            .scaledToFit()
            .frame(width: 80, height: 80)
            .position(controller.position)
            .gesture(
                DragGesture()
                    .onChanged { value in
                        if dragStart == nil { dragStart = controller.position }   // remember where we began
                        controller.position = CGPoint(
                            x: dragStart!.x + value.translation.width,
                            y: dragStart!.y + value.translation.height)
                        controller.state = .idle(until: Date.now.addingTimeInterval(3))
                    }
                    .onEnded { _ in
                        dragStart = nil
                        controller.decideWhatToDo()
                    }
            )

        

    }
    
    
}
