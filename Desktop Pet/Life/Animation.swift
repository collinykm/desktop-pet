import Foundation

struct Animation {
    let frames: [String]
    let frameDuration: TimeInterval   // seconds
}

private let idleAnimation = Animation(
    frames: ["idle_0", "idle_0", "idle_0", "idle_1", "idle_1", "idle_0", "idle_0", "blink", "idle_0", "idle_1"],
    frameDuration: 0.3)
private let walkAnimation = Animation(
    frames: ["walk_0", "walk_1", "walk_2", "walk_3"],
    frameDuration: 0.15)

private var frameIndex = 0

func animate(lastAnimationTime: Date, state: PetState) -> (name: String, time: Date)? {
    let animation: Animation
    switch state {
        case .idle:    animation = idleAnimation
        case .walking: animation = walkAnimation
    
        case .clicked: return ("blink", Date.now)
        
    }

    guard Date.now.timeIntervalSince(lastAnimationTime) >= animation.frameDuration else { return nil}
    frameIndex = (frameIndex + 1) % animation.frames.count
    return (animation.frames[frameIndex], Date.now)
}
