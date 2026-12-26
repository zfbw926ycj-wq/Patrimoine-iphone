import SwiftUI

struct PortfolioAsset: Identifiable {
    let id: UUID
    let name: String
    let category: String
    let value: Double
    let iconName: String

    init(name: String, category: String, value: Double, iconName: String) {
        self.id = UUID()
        self.name = name
        self.category = category
        self.value = value
        self.iconName = iconName
    }
}

struct ContentView: View {
    private let assets = [
        PortfolioAsset(name: "Compte courant", category: "Liquidités", value: 8_450, iconName: "banknote"),
        PortfolioAsset(name: "Livret A", category: "Épargne", value: 5_300, iconName: "lock"),
        PortfolioAsset(name: "PEA", category: "Investissements", value: 24_600, iconName: "chart.line.uptrend.xyaxis"),
        PortfolioAsset(name: "Assurance-vie", category: "Épargne", value: 15_200, iconName: "shield")
    ]

    private var total: Double {
        assets.reduce(0) { $0 + $1.value }
    }

    private func value(for category: String) -> Double {
        assets.filter { $0.category == category }.reduce(0) { $0 + $1.value }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Valeur totale")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text(total, format: .currency(code: "EUR"))
                            .font(.largeTitle)
                            .bold()
                        Text("Données de démonstration")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, 8)
                }

                Section("Répartition") {
                    ForEach(["Liquidités", "Épargne", "Investissements"], id: \.self) { category in
                        HStack {
                            Text(category)
                            Spacer()
                            Text(value(for: category), format: .currency(code: "EUR"))
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                Section("Comptes et placements") {
                    ForEach(assets) { asset in
                        HStack(spacing: 12) {
                            Image(systemName: asset.iconName)
                                .frame(width: 28)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(asset.name)
                                Text(asset.category)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(asset.value, format: .currency(code: "EUR"))
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Patrimoine")
        }
    }
}

#Preview {
    ContentView()
}
