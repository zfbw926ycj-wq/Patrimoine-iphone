import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .font(.largeTitle)
                Text("Mon patrimoine")
                    .font(.title)
                Text("Votre tableau de bord personnel")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("Patrimoine")
        }
    }
}

#Preview {
    ContentView()
}
