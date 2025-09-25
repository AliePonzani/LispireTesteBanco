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
    @StateObject private var viewModel: ContentViewModel

    init() {
        _viewModel = StateObject(wrappedValue: ContentViewModel(modelContext: nil))
    }
    
    @State private var listTags: Bool = false
    @State private var selectedTags:[Tag] = []

    var body: some View {
        NavigationSplitView {
            List {
                NavigationLink {
                    VStack{
                        Button(action: {
                            Task {
                                if let imageData = UIImage(named: "bibliotecameianoite")?.pngData() {
                                    let newInspiration = Inspiration(
                                        title: "Nova Inspiração #\(viewModel.inspirations.count + 1)",
                                        inspirationContent: .image(imageData)
                                    )
                                    // Salva newInspiration...
                                    if !selectedTags.isEmpty{
                                        newInspiration.tags = selectedTags
                                    }
                                    await viewModel.addInspiracao(newInspiration: newInspiration)
                                }
                            }
                        }) {
                            Label("Add Inspiracao", systemImage: "plus")
                        }
                        Button(action: {
                            listTags.toggle()
                        }) {
                            Label("Add Inspiracao c/ tag", systemImage: "plus")
                        }
                        if listTags {
                            if viewModel.tags.isEmpty{
                                Text("Nenhuma tag adicionada ainda!!!")
                            }
                            List {
                                ForEach(viewModel.tags) { tag in
                                    Button(action: {
                                        if selectedTags.contains(tag) {
                                            // Remove o tag
                                            selectedTags.removeAll(where: { $0 == tag })
                                        } else {
                                            // Adiciona o tag
                                            selectedTags.append(tag)
                                        }
                                    }) {
                                        HStack {
                                            Text(tag.name)
                                            Spacer()
                                            if selectedTags.contains(tag) {
                                                Image(systemName: "checkmark")
                                                    .foregroundColor(.blue)
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        if viewModel.isLoading {
                            ProgressView("Carregando livros...")
                        } else {
                            List {
                                ForEach(viewModel.inspirations) { inspiration in
                                    NavigationLink{
                                        Text(inspiration.title)
                                        if let textInpiration = inspiration.textContent {
                                            Text(textInpiration)
                                        }
                                        if let data = inspiration.imageContent, let uiImage = UIImage(data: data) {
                                            Image(uiImage: uiImage).resizable()
                                        }
                                    } label: {
                                        HStack{
                                            Text(inspiration.title)
                                            if let tags = inspiration.tags {
                                                ForEach(tags) { tag in
                                                    Image(systemName: "bookmark.fill").foregroundColor(tag.stringToColor())
                                                }
                                            }
                                        }
                                    }
                                }
                                .onDelete(perform: viewModel.deleteInspiration)
                            }
                        }
                    }
                } label: {
                    Text("Inspiracoes")
                }
                
                .task {
                    await viewModel.loadInspirations()
                }
                
                NavigationLink {
                    VStack{
                        Button(action: {
                            Task {
                                let newTag = Tag(name: "Nova Tag #\(viewModel.tags.count + 1)", color: .red)
                                await viewModel.addTag(newTag: newTag)
                            }
                        }) {
                            Label("Add Tags", systemImage: "plus")
                        }
                        if viewModel.isLoading {
                            ProgressView("Carregando livros...")
                        } else {
                            if viewModel.tags.isEmpty {
                                Spacer()
                                Text("Nenhuma tag adicionada ainda")
                                Spacer()
                            }
                            List {
                                ForEach(viewModel.tags) { tag in
                                    HStack{
                                        Image(systemName: "bookmark.fill").foregroundColor(tag.stringToColor())
                                        Text(tag.name)
                                    }
                                }
                                //                            .onDelete(perform: viewModel.deleteInspiration)
                            }
                        }
                    }
                    .task {
                        await viewModel.loadTags()
                    }
                } label: {
                    Text("Tags")
                }
            }
        } detail: {
            Text("Select an item")
        }
        .task {
            viewModel.updateContext(modelContext)
        }
        
    }

}

#Preview {
    ContentView()
        .modelContainer(for: Inspiration.self, inMemory: true)
}
