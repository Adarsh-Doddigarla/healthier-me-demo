import SwiftUI

struct GroceryItemRowView: View {
    let item: ShoppingItem

    @Environment(GroceryListViewModel.self) private var viewModel

    var body: some View {
        HStack {
            Button {
                viewModel.toggleItem(item)
            } label: {
                Image(systemName: item.isChecked ? "checkmark.square.fill" : "square")
                    .foregroundStyle(item.isChecked ? .green : .secondary)
            }
            .buttonStyle(.plain)

            Text(item.ingredientName)
            Spacer()
            Text("\(quantityText) \(item.unit)")
                .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(item.ingredientName), \(quantityText) \(item.unit)")
    }

    private var quantityText: String {
        if item.totalQuantity.rounded() == item.totalQuantity {
            return String(format: "%.0f", item.totalQuantity)
        }

        return String(format: "%.1f", item.totalQuantity)
    }
}
