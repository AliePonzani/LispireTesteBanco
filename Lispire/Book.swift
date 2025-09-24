//
//  Book.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 23/09/25.
//

import Foundation
import SwiftData

@Model
final class Book: Identifiable {
    var id: UUID = UUID()
    var coverImage: Data?
    
    // 1:1 com cascade
    @Relationship(deleteRule: .cascade, inverse: \BookDescription.book)
    var bookDescription: BookDescription?
    
    // 1 → N com cascade - TORNAR OPCIONAL
    @Relationship(deleteRule: .cascade, inverse: \Topic.book)
    var atos: [Topic]? // Opcional para CloudKit
    
    // 1 → N com cascade - TORNAR OPCIONAL
    @Relationship(deleteRule: .cascade, inverse: \Persona.book)
    var personas: [Persona]? // Opcional para CloudKit
    
    // 1 → N com cascade - TORNAR OPCIONAL
    @Relationship(deleteRule: .cascade, inverse: \Chapter.book)
    var chapters: [Chapter]? // Opcional para CloudKit
    
    init(id: UUID = UUID(), coverImage: Data? = nil, bookDescription: BookDescription? = nil, atos: [Topic]? = nil, personas: [Persona]? = nil, chapters: [Chapter]? = nil) {
        self.id = id
        self.coverImage = coverImage
        self.bookDescription = bookDescription
        self.atos = atos
        self.personas = personas
        self.chapters = chapters
    }
}
