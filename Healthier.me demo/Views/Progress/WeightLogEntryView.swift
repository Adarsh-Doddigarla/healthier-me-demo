import SwiftUI

struct WeightLogEntryView: View {
    @Environment(ProgressViewModel.self) private var viewModel
    @Environment(\.dismiss) private var dismiss

    @State private var weightText = ""
    @State private var note = ""

    var body: some View {
        NavigationStack {
            Form {
                TextField("Weight in kg", text: $weightText)
                    .keyboardType(.decimalPad)

                TextField("Note", text: $note, axis: .vertical)
            }
            .navigationTitle("Log Weight")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        if let weight = Double(weightText) {
                            viewModel.logWeight(kg: weight, note: note.isEmpty ? nil : note)
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}
