import SwiftUI

/// Layout E — An elegant, image-free "printed menu" style driven by
/// typography and dotted price leaders. A more upscale feel.
struct PrintedMenuView: View {
  var body: some View {
    ScrollView {
      VStack(spacing: 28) {
        masthead
        
        ForEach(MenuItem.Category.allCases) { category in
          VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 10) {
              Image(systemName: category.symbol)
                .foregroundStyle(Farolito.red)
              Text(category.rawValue.uppercased())
                .font(.headline)
                .tracking(3)
                .foregroundStyle(Farolito.charcoal)
              Rectangle()
                .fill(Farolito.red.opacity(0.4))
                .frame(height: 1)
            }
            
            ForEach(SampleMenu.items(in: category)) { item in
              PrintedRow(item: item)
            }
          }
          .padding(.horizontal, 28)
        }
      }
      .padding(.vertical, 32)
    }
    .background(Farolito.cream)
  }

    private var masthead: some View {
        VStack(spacing: 6) {
            Image(systemName: "lantern")
                .font(.system(size: 36))
                .foregroundStyle(Farolito.gold)
            Text("EL FAROLITO")
                .font(.system(.largeTitle, design: .serif).bold())
                .tracking(2)
                .foregroundStyle(Farolito.charcoal)
            Text("· Auténtica Cocina Mexicana ·")
                .font(.system(.subheadline, design: .serif).italic())
                .foregroundStyle(.secondary)
        }
        .padding(.bottom, 8)
    }
}

private struct PrintedRow: View {
  let item: MenuItem
  
  var body: some View {
    VStack(alignment: .leading, spacing: 4) {
      HStack(alignment: .firstTextBaseline, spacing: 6) {
        Text(item.name)
          .font(.system(.body, design: .serif).weight(.semibold))
          .foregroundStyle(Farolito.charcoal)
        if item.isPopular {
          Image(systemName: "star.fill")
            .font(.caption2)
            .foregroundStyle(Farolito.gold)
        }
        
        Line()
          .stroke(style: StrokeStyle(lineWidth: 1, dash: [1, 4]))
          .frame(height: 1)
          .foregroundStyle(.secondary.opacity(0.5))
        
        Text(item.formattedPrice)
          .font(.system(.body, design: .serif).weight(.semibold))
          .foregroundStyle(Farolito.red)
      }
      
      Text(item.description)
        .font(.system(.caption, design: .serif))
        .foregroundStyle(.secondary)
    }
    .padding(.vertical, 2)
  }
}

/// A simple horizontal line used as a dotted price leader.
private struct Line: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        return path
    }
}

#Preview("Layout E — Printed Menu") {
    PrintedMenuView()
}
