import SwiftUI

/// Layout B — A two-column photo grid, great for a visual,
/// browse-everything menu experience.
struct GridMenuView: View {
    private let columns = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 14) {
                ForEach(SampleMenu.items) { item in
                    GridCard(item: item)
                }
            }
            .padding(16)
        }
        .background(Farolito.cream)
        .safeAreaInset(edge: .top) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("El Farolito")
                        .font(.title.bold())
                        .foregroundStyle(Farolito.charcoal)
                    Text("Taquería & Cocina")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "bag.fill")
                    .font(.title3)
                    .foregroundStyle(.white)
                    .padding(12)
                    .background(Farolito.red, in: Circle())
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(.ultraThinMaterial)
        }
    }
}

private struct GridCard: View {
    let item: MenuItem

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topTrailing) {
                Rectangle()
                    .fill(item.tint.gradient)
                    .frame(height: 120)
                    .overlay {
                        Image(systemName: item.symbol)
                            .font(.system(size: 44))
                            .foregroundStyle(.white.opacity(0.9))
                    }

                if item.isPopular {
                    Text("★ Popular")
                        .font(.caption2.bold())
                        .foregroundStyle(Farolito.charcoal)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Farolito.gold, in: Capsule())
                        .padding(8)
                }
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(item.name)
                    .font(.subheadline.bold())
                    .foregroundStyle(Farolito.charcoal)
                    .lineLimit(1)

                Text(item.description)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .frame(height: 30, alignment: .top)

                HStack {
                    Text(item.formattedPrice)
                        .font(.subheadline.bold())
                        .foregroundStyle(Farolito.green)
                    Spacer()
                    Image(systemName: "plus")
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(6)
                        .background(Farolito.red, in: Circle())
                }
            }
            .padding(12)
        }
        .background(.white, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: .black.opacity(0.06), radius: 6, y: 3)
    }
}

#Preview("Layout B — Photo Grid") {
    GridMenuView()
}
