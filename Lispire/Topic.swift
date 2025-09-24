//
//  Topic.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 24/09/25.
//

import Foundation
import SwiftData

@Model
final class Topic: Identifiable { // Adicionar Identifiable
    var id: UUID = UUID()
    var title: String = ""
    var details: String = ""
    
    // Relacionamento inverso (sem @Relationship para evitar referência circular)
    var bookDescription: BookDescription?
    var book: Book?
    
    init(id: UUID = UUID(), title: String, details: String) {
        self.id = id
        self.title = title
        self.details = details
    }
}
