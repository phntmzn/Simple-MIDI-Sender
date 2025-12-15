import SwiftUI

struct SendView: View {

    @State private var note: Double = 60
    @State private var velocity: Double = 100
    private let midiOutput = MIDIOutput()

    var body: some View {
        VStack(spacing: 20) {
            Text("MIDI Sender")
                .font(.largeTitle)
                .bold()
                .padding()

            VStack {
                Text("Note: \(Int(note))")
                Slider(value: $note, in: 0...127, step: 1)
            }

            VStack {
                Text("Velocity: \(Int(velocity))")
                Slider(value: $velocity, in: 0...127, step: 1)
            }

            Button("Send Note") {
                midiOutput.sendNote(note: UInt8(note), velocity: UInt8(velocity), channel: 0)
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)

            Spacer()
        }
        .padding()
    }
}

struct SendView_Previews: PreviewProvider {
    static var previews: some View {
        SendView()
    }
}
