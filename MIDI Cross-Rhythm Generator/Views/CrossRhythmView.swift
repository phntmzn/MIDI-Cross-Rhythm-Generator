import SwiftUI

struct CrossRhythmView: View {

    @State private var pattern: [(a: Bool, b: Bool)] = []
    private let cross = CrossPattern()

    var body: some View {
        VStack(spacing: 20) {
            Text("MIDI Cross Rhythm Generator")
                .font(.largeTitle)
                .bold()
                .padding()

            VStack(spacing: 8) {
                ForEach(0..<pattern.count, id: \.self) { i in
                    HStack(spacing: 8) {
                        Circle()
                            .fill(pattern[i].a ? Color.red : Color.gray.opacity(0.3))
                            .frame(width: 20, height: 20)
                        Circle()
                            .fill(pattern[i].b ? Color.blue : Color.gray.opacity(0.3))
                            .frame(width: 20, height: 20)
                        Text("Step \(i)")
                            .font(.caption)
                    }
                }
            }

            Button("Generate Cross Rhythm") {
                pattern = cross.generate(stepsA: 3, stepsB: 4, length: 12)
            }
            .padding()
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(8)

            Spacer()
        }
        .padding()
    }
}

struct CrossRhythmView_Previews: PreviewProvider {
    static var previews: some View {
        CrossRhythmView()
    }
}
