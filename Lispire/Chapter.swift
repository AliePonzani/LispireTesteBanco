//
//  Chapter.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 24/09/25.
//

import Foundation
import SwiftData

@Model
final class Chapter: Identifiable {
    var id: UUID = UUID()
    var title: String = ""
    var story: String = ""

    // N → N - TORNAR OPCIONAL
    @Relationship(inverse: \Tag.chapters)
    var tags: [Tag]? // Opcional para CloudKit
    
    var book: Book?
    
    init(id: UUID = UUID(), title: String, story: String, tags: [Tag]? = nil) {
        self.id = id
        self.title = title
        self.story = story
        self.tags = tags
    }
}
