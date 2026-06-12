import SwiftUI

/// Layout D — A "home" storefront: a welcome banner, a horizontally
/// scrolling popular carousel, and category quick-links.
struct HomeCarouselView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                banner

                section(title: "Most Popular") {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(SampleMenu.popular) { item in
                                CarouselCard(item: item)
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }

                VStack(alignment: .leading, spacing: 14) {
                    Text("Browse the Menu")
                        .font(.title3.bold())
                        .foregroundStyle(Farolito.charcoal)
                        .padding(.horizontal, 20)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 14) {
                        ForEach(MenuItem.Category.allCases) { category in
                            CategoryTile(category: category)
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }
            .padding(.vertical, 20)
        }
        .background(Farolito.cream)
    }

    private var banner: some View {
        ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Farolito.green.gradient)

            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text("¡Bienvenidos!")
                        .font(.title.bold())
                        .foregroundStyle(.white)
                    Text("Free horchata on orders over $20 today.")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.9))
                }
                Spacer()
                Image(systemName: "takeoutbag.and.cup.and.straw.fill")
                    .font(.system(size: 50))
                    .foregroundStyle(.white.opacity(0.85))
            }
            .padding(22)
        }
        .frame(height: 130)
        .padding(.horizontal, 20)
    }

    private func section<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(title)
                .font(.title3.bold())
                .foregroundStyle(Farolito.charcoal)
                .padding(.horizontal, 20)
            content()
        }
    }
}

private struct CarouselCard: View {
    let item: MenuItem

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Rectangle()
                .fill(item.tint.gradient)
                .frame(width: 180, height: 130)
                .overlay {
                    Image(systemName: item.symbol)
                        .font(.system(size: 48))
                        .foregroundStyle(.white.opacity(0.9))
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.subheadline.bold())
                    .foregroundStyle(Farolito.charcoal)
                    .lineLimit(1)
                Text(item.formattedPrice)
                    .font(.caption.bold())
                    .foregroundStyle(Farolito.green)
            }
            .padding(12)
            .frame(width: 180, alignment: .leading)
        }
        .background(.white, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: .black.opacity(0.07), radius: 8, y: 4)
    }
}

private struct CategoryTile: View {
    let category: MenuItem.Category

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: category.symbol)
                .font(.title2)
                .foregroundStyle(Farolito.red)
                .frame(width: 44, height: 44)
                .background(Farolito.red.opacity(0.12), in: Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(category.rawValue)
                    .font(.subheadline.bold())
                    .foregroundStyle(Farolito.charcoal)
                Text("\(SampleMenu.items(in: category).count) items")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(14)
        .background(.white, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .shadow(color: .black.opacity(0.05), radius: 5, y: 2)
    }
}

#Preview("Layout D — Home Carousel") {
    HomeCarouselView()
}
