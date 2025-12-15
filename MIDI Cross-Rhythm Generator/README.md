# MIDI Cross-Rhythm Generator

A Swift-based application that generates polyrhythmic cross-rhythms from MIDI input and visualizes them in real time. Ideal for rhythm experimentation, practice, and composition.

---

## Features

- Generate cross-rhythms with two independent step intervals
- Visualize rhythm steps for two simultaneous patterns (A and B)
- SwiftUI interface with interactive generation
- Modular architecture separating MIDI input, rhythm engine, and UI

---

## Project Structure

```
MIDICrossRhythm/
├── MIDI/
│   └── MIDIManager.swift        # Handles incoming MIDI notes
├── Rhythm/
│   └── CrossPattern.swift       # Generates cross-rhythm sequences
└── Views/
    └── CrossRhythmView.swift    # SwiftUI view displaying the rhythms
```

---

## How It Works

1. **MIDIManager** listens for incoming Note On events.
2. **CrossPattern** generates a sequence of boolean hits for rhythms A and B.
3. **CrossRhythmView** displays each step and highlights active hits.

```
MIDI → CrossPattern → SwiftUI Visualization
```

---

## Example Usage

### Generate a Cross Rhythm
```swift
let cross = CrossPattern()
let pattern = cross.generate(stepsA: 3, stepsB: 4, length: 12)
for (index, step) in pattern.enumerated() {
    print("Step \(index): A=\(step.a), B=\(step.b)")
}
```

### Display in SwiftUI
```swift
CrossRhythmView() // Visualizes generated cross-rhythm
```

---

## Roadmap

- Allow live MIDI input to trigger steps
- Variable tempo / step timing
- Playback with MIDI output
- Customizable step counts and polyrhythm patterns
- Export cross-rhythm patterns for further composition

---

## License

MIT License

Generate, visualize, and experiment with MIDI-driven cross-rhythms using Swift and SwiftUI.
