import Foundation

/// CrossPattern
/// Generates polyrhythmic cross-rhythms for MIDI sequencing
final class CrossPattern {

    /// Generates a cross-rhythm sequence for two rhythms
    /// - Parameters:
    ///   - stepsA: Step interval for rhythm A
    ///   - stepsB: Step interval for rhythm B
    ///   - length: Total number of steps
    /// - Returns: Array of tuples representing hits for rhythm A and B
    func generate(stepsA: Int, stepsB: Int, length: Int) -> [(a: Bool, b: Bool)] {
        var pattern: [(Bool, Bool)] = []
        for i in 0..<length {
            let hitA = i % stepsA == 0
            let hitB = i % stepsB == 0
            pattern.append((hitA, hitB))
        }
        return pattern
    }
}

// Example usage
let cross = CrossPattern()
let pattern = cross.generate(stepsA: 3, stepsB: 4, length: 12)
for (index, step) in pattern.enumerated() {
    print("Step \(index): A=\(step.a), B=\(step.b)")
}
