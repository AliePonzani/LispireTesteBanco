//
//  Inspiration.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 23/09/25.
//

import Foundation
import SwiftData

@Model
final class Inspiration : Identifiable {
    var id: UUID = UUID()
    var title: String = ""
    
    var textContent: String?
    var audioContent: Data?
    var imageContent: Data?
    var videoContent: String?
    var linkContent: String?
    
    // TORNAR OPCIONAL
    @Relationship(inverse: \Tag.inspirations)
    var tags: [Tag]? // Opcional para CloudKit
    
    init(id: UUID? = nil, title: String, textContent: String? = nil, audioContent: Data? = nil, imageContent: Data? = nil, videoContent: String? = nil, linkContent: String? = nil, tags:[Tag]? = nil) {
        self.id = id ?? UUID()
        self.title = title
        self.textContent = textContent
        self.audioContent = audioContent
        self.imageContent = imageContent
        self.videoContent = videoContent
        self.linkContent = linkContent
        self.tags = tags
    }
}

