import SwiftUI

/// Layout A — A bold hero header featuring the dish of the day,
/// followed by a vertical stack of popular items.
struct HeroMenuView: View {
    private let featured = SampleMenu.items[0]

    // MARK: - Tunable parameters
    /// Corner radius of the main hero card. Adjust live with the slider below the card.
    @State private var cornerRadius: CGFloat = 28

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                heroCard

                radiusTuner

                VStack(alignment: .leading, spacing: 16) {
                    Text("Crowd Favorites")
                        .font(.title2.bold())
                        .foregroundStyle(Farolito.charcoal)

                    ForEach(SampleMenu.popular) { item in
                        HeroRow(item: item)
                    }
                }
                .padding(.horizontal, 20)
            }
            .padding(.bottom, 32)
        }
        .background(Farolito.cream)
    }

    private var heroCard: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [Farolito.red, Farolito.charcoal],
                startPoint: .topTrailing,
                endPoint: .bottomLeading
            )

            Image(systemName: featured.symbol)
                .font(.system(size: 160))
                .foregroundStyle(.white.opacity(0.12))
                .offset(x: 90, y: -20)

            VStack(alignment: .leading, spacing: 8) {
                Text("EL FAROLITO")
                    .font(.caption.bold())
                    .tracking(4)
                    .foregroundStyle(Farolito.gold)

                Text("Dish of the Day")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))

                Text(featured.name)
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text(featured.description)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.9))
                    .fixedSize(horizontal: false, vertical: true)

                HStack {
                    Text(featured.formattedPrice)
                        .font(.title3.bold())
                        .foregroundStyle(.white)

                    Spacer()

                    Text("Order Now")
                        .font(.subheadline.bold())
                        .foregroundStyle(Farolito.charcoal)
                        .padding(.horizontal, 18)
                        .padding(.vertical, 10)
                        .background(Farolito.gold, in: Capsule())
                }
                .padding(.top, 6)
            }
            .padding(24)
        }
        .frame(height: 360)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .padding(.horizontal, 20)
        .padding(.top, 20)
    }

    /// Live control for experimenting with the hero card's corner radius.
    private var radiusTuner: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Corner Radius")
                    .font(.subheadline.bold())
                    .foregroundStyle(Farolito.charcoal)
                Spacer()
                Text("\(Int(cornerRadius)) pt")
                    .font(.subheadline.monospacedDigit())
                    .foregroundStyle(Farolito.green)
            }

            Slider(value: $cornerRadius, in: 0...80, step: 1) {
                Text("Corner Radius")
            } minimumValueLabel: {
                Text("0").font(.caption2).foregroundStyle(.secondary)
            } maximumValueLabel: {
                Text("80").font(.caption2).foregroundStyle(.secondary)
            }
            .tint(Farolito.red)
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .shadow(color: .black.opacity(0.05), radius: 6, y: 3)
        .padding(.horizontal, 20)
    }
}

private struct HeroRow: View {
    let item: MenuItem

    var body: some View {
        HStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(item.tint.gradient)
                .frame(width: 64, height: 64)
                .overlay {
                    Image(systemName: item.symbol)
                        .font(.title2)
                        .foregroundStyle(.white)
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.headline)
                    .foregroundStyle(Farolito.charcoal)
                Text(item.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            Spacer()

            Text(item.formattedPrice)
                .font(.subheadline.bold())
                .foregroundStyle(Farolito.green)
        }
        .padding(12)
        .background(.white, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .shadow(color: .black.opacity(0.05), radius: 6, y: 3)
    }
}

#Preview("Layout A — Hero Header") {
    HeroMenuView()
}
