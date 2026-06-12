import SwiftUI

/// Layout C — Sticky category chips at the top with sectioned rows below.
/// Classic for a full menu with many categories.
struct CategoryMenuView: View {
    @State private var selected: MenuItem.Category = .tacos

  var body: some View {
    VStack(spacing: 0) {
      header
      categoryBar
      
      ScrollView {
        LazyVStack(alignment: .leading, spacing: 12) {
          ForEach(SampleMenu.items(in: selected)) { item in
            CategoryRow(item: item)
          }
        }
        .padding(16)
      }
    }
    .background(Farolito.cream)
  }

    private var header: some View {
        HStack(spacing: 12) {
            Image(systemName: "lantern")
                .font(.title)
                .foregroundStyle(Farolito.gold)
                .padding(10)
                .background(Farolito.charcoal, in: Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text("El Farolito")
                    .font(.title2.bold())
                    .foregroundStyle(Farolito.charcoal)
                Text("Open until 11:00 PM")
                    .font(.caption)
                    .foregroundStyle(Farolito.green)
            }
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    private var categoryBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(MenuItem.Category.allCases) { category in
                    let isOn = category == selected
                    Label(category.rawValue, systemImage: category.symbol)
                        .font(.subheadline.bold())
                        .foregroundStyle(isOn ? .white : Farolito.charcoal)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            isOn ? AnyShapeStyle(Farolito.red.gradient)
                                 : AnyShapeStyle(.white),
                            in: Capsule()
                        )
                        .onTapGesture {
                            withAnimation(.snappy) { selected = category }
                        }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 4)
        }
    }
}

private struct CategoryRow: View {
    let item: MenuItem

    var body: some View {
        HStack(spacing: 14) {
            Circle()
                .fill(item.tint.gradient)
                .frame(width: 56, height: 56)
                .overlay {
                    Image(systemName: item.symbol)
                        .foregroundStyle(.white)
                }

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text(item.name)
                        .font(.headline)
                        .foregroundStyle(Farolito.charcoal)
                    if item.isPopular {
                        Image(systemName: "star.fill")
                            .font(.caption2)
                            .foregroundStyle(Farolito.gold)
                    }
                }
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
        .padding(.vertical, 8)
        .overlay(alignment: .bottom) {
            Divider().padding(.leading, 70)
        }
    }
}

#Preview("Layout C — Category Tabs") {
    CategoryMenuView()
}
