import SwiftUI

struct FilterView: View {
    @ObservedObject var viewModel: ProductViewModel
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var dataService: DataService
    @State private var tempMinPrice: String = ""
    @State private var tempMaxPrice: String = ""
    @State private var tempMinRating: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Category") {
                    Picker("Category", selection: $viewModel.selectedCategory) {
                        ForEach(dataService.categories) { category in
                            Text(category.name).tag(category)
                        }
                    }
                }
                
                Section("Price Range") {
                    HStack {
                        TextField("Min Price", text: $tempMinPrice)
                            .keyboardType(.decimalPad)
                        Text("to")
                        TextField("Max Price", text: $tempMaxPrice)
                            .keyboardType(.decimalPad)
                    }
                }
                
                Section("Rating") {
                    TextField("Minimum Rating (1-5)", text: $tempMinRating)
                        .keyboardType(.decimalPad)
                }
                
                Section {
                    Button("Apply Filters") {
                        applyFilters()
                        dismiss()
                    }
                    
                    Button("Clear Filters", role: .destructive) {
                        clearFilters()
                        dismiss()
                    }
                }
            }
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        applyFilters()
                        dismiss()
                    }
                }
            }
        }
    }
    
    func applyFilters() {
        viewModel.minPrice = Double(tempMinPrice)
        viewModel.maxPrice = Double(tempMaxPrice)
        viewModel.minRating = Double(tempMinRating)
        viewModel.applyFilters()
    }
    
    func clearFilters() {
        tempMinPrice = ""
        tempMaxPrice = ""
        tempMinRating = ""
        viewModel.clearFilters()
    }
}


