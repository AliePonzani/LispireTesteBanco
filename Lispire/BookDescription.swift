//
//  BookDescription.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 24/09/25.
//

import Foundation
import SwiftData

@Model
final class BookDescription: Identifiable {
    var id: UUID = UUID()
    var title: String = ""
    var subtitle: String?
    var genre: String?
    
    // 1 → N com Cascade - TORNAR OPCIONAL
    @Relationship(deleteRule: .cascade, inverse: \Topic.bookDescription)
    var topics: [Topic]? // Opcional para CloudKit
    
    var book: Book?
    
    init(id: UUID = UUID(), title: String, subtitle: String? = nil, genre: String? = nil, topics: [Topic]? = nil) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.genre = genre
        self.topics = topics
    }
}
