import Foundation

/// MIDIEvent
/// Represents a single MIDI message for the Simple MIDI Sender app
struct MIDIEvent: Identifiable {
    let id = UUID()
    var note: UInt8
    var velocity: UInt8
    var channel: UInt8
    var timestamp: TimeInterval

    init(note: UInt8, velocity: UInt8, channel: UInt8, timestamp: TimeInterval = Date().timeIntervalSince1970) {
        self.note = note
        self.velocity = velocity
        self.channel = channel
        self.timestamp = timestamp
    }
}

// Example usage
let exampleEvent = MIDIEvent(note: 60, velocity: 127, channel: 0)
print("MIDIEvent: Note \(exampleEvent.note), Velocity \(exampleEvent.velocity), Channel \(exampleEvent.channel), Timestamp \(exampleEvent.timestamp)")
