//
//  ContentView.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 23/09/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var inspirations: [Inspiration]

    var body: some View {
        NavigationSplitView {
            List {
                ForEach(inspirations) { inspiration in
                    NavigationLink {
                        Text("\(inspiration.title) id: \(inspiration.id)")
                    } label: {
                        Text(inspiration.title)
                    }
                }
                .onDelete(perform: deleteItems)
            }
#if os(macOS)
            .navigationSplitViewColumnWidth(min: 180, ideal: 200)
#endif
            .toolbar {
#if os(iOS)
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
#endif
                ToolbarItem {
                    Button(action: addItem) {
                        Label("Add Item", systemImage: "plus")
                    }
                }
            }
        } detail: {
            Text("Select an item")
        }
    }

    private func addItem() {
        withAnimation {
            let newInspiration = Inspiration(
                title: "Nova Inspiração #\(inspirations.count + 1)",
                textContent: "Conteúdo da inspiração..."
            )
            modelContext.insert(newInspiration)
            
            // Salvar explicitamente (recomendado para CloudKit)
            do {
                try modelContext.save()
            } catch {
                print("Erro ao salvar: \(error)")
            }
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                            modelContext.delete(inspirations[index])
            }
            
            // Salvar após deletar
            do {
                try modelContext.save()
            } catch {
                print("Erro ao deletar: \(error)")
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Inspiration.self, inMemory: true)
}
