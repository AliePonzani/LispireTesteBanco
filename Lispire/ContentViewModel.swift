//
//  ContentViewModel.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 25/09/25.
//

import Foundation
import SwiftData

@MainActor
class ContentViewModel: ObservableObject {
    @Published var tags: [Tag] = []
    @Published var isLoading: Bool = false
    
    @Published var inspirations: [Inspiration] = []
    private var modelContext: ModelContext?

    init(modelContext: ModelContext?) {
        self.modelContext = modelContext
    }

    func updateContext(_ context: ModelContext) {
        self.modelContext = context
    }

    func loadInspirations() async {
        guard let context = modelContext else {
            print("ModelContext não disponível")
            return
        }

        do {
            let fetchDescriptor = FetchDescriptor<Inspiration>()
            let results = try context.fetch(fetchDescriptor)
            inspirations = results
        } catch {
            print("Erro ao carregar inspirações: \(error)")
        }
    }
    
    func loadTags() async {
        guard let context = modelContext else {
            print("ModelContext não disponível")
            return
        }

        do {
            let fetchDescriptor = FetchDescriptor<Tag>()
            let results = try context.fetch(fetchDescriptor)
            tags = results
        } catch {
            print("Erro ao carregar tags: \(error)")
        }
    }
    
    
    func addInspiracao(newInspiration: Inspiration) async {
        await MainActor.run { self.isLoading = true }
        defer { Task { @MainActor in self.isLoading = false } }
        
        guard let context = modelContext else {
            print("ModelContext não disponível")
            return
        }
        context.insert(newInspiration)
        
        // Salvar explicitamente (recomendado para CloudKit)
        do {
            try context.save()
            await loadInspirations()
        } catch {
            print("Erro ao salvar inspiracao: \(error)")
        }
    }
    
    func addTag(newTag: Tag) async {
        await MainActor.run { self.isLoading = true }
        defer { Task { @MainActor in self.isLoading = false } }
        
        guard let context = modelContext else {
            print("ModelContext não disponível")
            return
        }
        context.insert(newTag)
        
        // Salvar explicitamente (recomendado para CloudKit)
        do {
            try context.save()
            await loadTags()
        } catch {
            print("Erro ao salvar tag: \(error)")
        }
    }
    
    func deleteInspiration(offsets: IndexSet) {
        guard let context = modelContext else {
            print("ModelContext não disponível")
            return
        }
        for index in offsets {
            let inspirationToDelete = inspirations[index]
            context.delete(inspirationToDelete)
        }
        
        do {
            try context.save()
            // Atualiza o array local removendo os itens deletados para refletir na UI
            inspirations.remove(atOffsets: offsets)
        } catch {
            print("Erro ao deletar inspiração: \(error)")
        }
    }

}

