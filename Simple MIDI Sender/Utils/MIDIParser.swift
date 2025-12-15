

import Foundation

/// MIDIParser
/// Utilities for formatting and summarizing MIDI messages
struct MIDIParser {

    /// Converts an array of MIDI bytes to a hexadecimal string
    static func bytesToHex(_ bytes: [UInt8]) -> String {
        return bytes.map { String(format: "%02X", $0) }.joined(separator: " ")
    }

    /// Converts an array of MIDIEvent objects to a human-readable summary
    static func summarizeEvents(_ events: [MIDIEvent]) -> String {
        events.map { "Note: \($0.note), Velocity: \($0.velocity), Channel: \($0.channel)" }
              .joined(separator: "\n")
    }

    /// Converts a timestamp to a formatted time string
    static func formatTimestamp(_ timestamp: TimeInterval) -> String {
        let date = Date(timeIntervalSince1970: timestamp)
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm:ss.SSS"
        return formatter.string(from: date)
    }
}

// Example usage
let midiBytes: [UInt8] = [0x90, 0x3C, 0x64]
print(MIDIParser.bytesToHex(midiBytes))