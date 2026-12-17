//
//  Movement.swift
//  Desktop Pet
//
//  Created by Collin Yang on 2026-11-27.
//

import Foundation

enum PetState {
    case idle(until: Date)
    case walking(to: CGPoint)
    case clicked

}
