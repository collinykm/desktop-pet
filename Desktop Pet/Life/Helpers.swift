import AppKit


func roll(probabilities: [Int], labels: [String]) -> String {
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

func randomPoint(_ window: NSWindow) -> CGPoint {
    let width = Int(window.frame.width)
    let height = Int(window.frame.height)
    return CGPoint(x: Int.random(in: 30...(width - 30)), y: Int.random(in: 30...(height-30)))
    
}

func pointsCloseEnough(p1: CGPoint, p2: CGPoint) -> Bool {
    let dx = abs(p1.x - p2.x)
    let dy = abs(p1.y - p2.y)
    return sqrt(dx*dx + dy*dy) < 10
}
