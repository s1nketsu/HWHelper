import SwiftUI
import SwiftData

struct MainView: View {
    
    // MARK: - Properties
    
    @Environment(\.modelContext) private var modelContext
    @Query(animation: .default) private var items: [Item]
    @State private var viewModel = MainViewModel()
    @State private var editMode: EditMode = .inactive
    
    // MARK: - Body
    
    var body: some View {
        contentView
    }
}

// MARK: - Views

private extension MainView {
    
    var contentView: some View {
        NavigationSplitView {
            List {
                ForEach(items) { item in
                    NavigationLink {
                        Text("Item at \(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))")
                    } label: {
                        Text(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .navigationTitle("Главная")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                
                if !editMode.isEditing {
                    ToolbarItem {
                        Button(action: addItem) {
                            Label("Add Item", systemImage: "plus")
                        }
                    }
                }
            }
            .environment(\.editMode, $editMode)
        } detail: {
            Text("Select an item")
        }
    }
}

// MARK: - Methods

private extension MainView {
    
    func addItem() {
        let newItem = Item(timestamp: Date())
        modelContext.insert(newItem)
    }
    
    func deleteItems(offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(items[index])
        }
    }
}

#Preview {
    MainView()
        .modelContainer(for: Item.self, inMemory: true)
}
