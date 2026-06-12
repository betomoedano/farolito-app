import SwiftUI

// MARK: - Shared dummy data for the El Farolito previews

/// A single menu item for the restaurant.
struct MenuItem: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let price: Double
    let category: Category
    let symbol: String          // SF Symbol used as a stand-in for a food photo
    let tint: Color             // Accent color for the item's placeholder art
    let isPopular: Bool

    var formattedPrice: String {
        price.formatted(.currency(code: "USD"))
    }
}

extension MenuItem {
    enum Category: String, CaseIterable, Identifiable {
        case tacos = "Tacos"
        case tortas = "Tortas"
        case sides = "Sides"
        case drinks = "Drinks"

        var id: String { rawValue }

        var symbol: String {
            switch self {
            case .tacos:  return "flame.fill"
            case .tortas: return "fork.knife"
            case .sides:  return "leaf.fill"
            case .drinks: return "cup.and.saucer.fill"
            }
        }
    }
}

// MARK: - Brand palette

enum Farolito {
    static let red = Color(red: 0.78, green: 0.16, blue: 0.16)
    static let green = Color(red: 0.13, green: 0.50, blue: 0.30)
    static let cream = Color(red: 0.98, green: 0.95, blue: 0.88)
    static let charcoal = Color(red: 0.12, green: 0.11, blue: 0.10)
    static let gold = Color(red: 0.90, green: 0.66, blue: 0.20)
}

// MARK: - Sample menu

enum SampleMenu {
    static let items: [MenuItem] = [
        MenuItem(name: "Tacos al Pastor",
                 description: "Marinated pork, pineapple, onion & cilantro on corn tortillas.",
                 price: 3.50, category: .tacos, symbol: "flame.fill",
                 tint: Farolito.red, isPopular: true),
        MenuItem(name: "Tacos de Carnitas",
                 description: "Slow-cooked pork, salsa verde, and fresh lime.",
                 price: 3.25, category: .tacos, symbol: "flame.fill",
                 tint: Color.orange, isPopular: true),
        MenuItem(name: "Tacos de Asada",
                 description: "Grilled steak, onions, cilantro, and roasted salsa.",
                 price: 3.75, category: .tacos, symbol: "flame.fill",
                 tint: Color.brown, isPopular: false),
        MenuItem(name: "Torta Cubana",
                 description: "Loaded bolillo roll with milanesa, ham, and avocado.",
                 price: 9.50, category: .tortas, symbol: "fork.knife",
                 tint: Farolito.gold, isPopular: true),
        MenuItem(name: "Torta Ahogada",
                 description: "Crispy roll drowned in spicy tomato salsa, Guadalajara style.",
                 price: 8.75, category: .tortas, symbol: "fork.knife",
                 tint: Farolito.red, isPopular: false),
        MenuItem(name: "Guacamole & Chips",
                 description: "Hand-mashed avocado with lime, onion, and warm totopos.",
                 price: 6.00, category: .sides, symbol: "leaf.fill",
                 tint: Farolito.green, isPopular: true),
        MenuItem(name: "Elote",
                 description: "Grilled street corn with crema, cotija, and chili powder.",
                 price: 4.50, category: .sides, symbol: "leaf.fill",
                 tint: Color.yellow, isPopular: false),
        MenuItem(name: "Horchata",
                 description: "House-made rice & cinnamon drink, served ice cold.",
                 price: 3.00, category: .drinks, symbol: "cup.and.saucer.fill",
                 tint: Color.brown, isPopular: true),
        MenuItem(name: "Agua de Jamaica",
                 description: "Refreshing hibiscus flower water, lightly sweetened.",
                 price: 3.00, category: .drinks, symbol: "cup.and.saucer.fill",
                 tint: Color.pink, isPopular: false),
    ]

    static func items(in category: MenuItem.Category) -> [MenuItem] {
        items.filter { $0.category == category }
    }

    static var popular: [MenuItem] {
        items.filter(\.isPopular)
    }
}
