

# Simple MIDI Sender

A Swift-based application that allows users to send MIDI notes to connected MIDI devices in real time.

---

## Features

- Send MIDI notes with adjustable velocity
- Real-time output to connected MIDI devices using CoreMIDI
- SwiftUI interface for controlling notes and velocity
- Utilities for parsing and displaying MIDI messages

---

## Project Structure

```
Simple MIDI Sender/
├── MIDI/
│   └── MIDIOutput.swift       # Handles MIDI output
├── Views/
│   └── SendView.swift         # SwiftUI view for sending notes
├── Models/
│   └── MIDIEvent.swift        # Represents MIDI messages
└── Utilities/
    └── MIDIParser.swift       # Helper functions for MIDI data
```

---

## Usage

### 1. Initialize MIDI Output
```swift
let midiOutput = MIDIOutput()
```

### 2. Use SwiftUI Send View
```swift
SendView() // Allows user to select note and velocity and send notes
```

### 3. Format MIDI Data
```swift
let midiBytes: [UInt8] = [0x90, 0x3C, 0x64]
print(MIDIParser.bytesToHex(midiBytes)) // "90 3C 64"
```

---

## Roadmap

- Support multiple MIDI channels and devices
- Record and playback sent notes
- Visual feedback for active notes

---

## License

MIT License

Send MIDI notes easily from a SwiftUI app using CoreMIDI.