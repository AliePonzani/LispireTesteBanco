//
//  Inspiration.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 23/09/25.
//

import Foundation
import SwiftData

enum InspirationContent {
    case text(String)
    case image(Data)
    case cameraPhoto(Data)
    case audio(Data)
    case link(URL)
}

@Model
final class Inspiration : Identifiable {
    var id: UUID = UUID()
    var title: String = ""
    
    var textContent: String?
    var audioContent: Data?
    var imageContent: Data?
    var linkContent: String?
    
    // TORNAR OPCIONAL
    @Relationship(inverse: \Tag.inspirations)
    var tags: [Tag]? // Opcional para CloudKit
    
    init(id: UUID? = nil, title: String, inspirationContent: InspirationContent, tags:[Tag]? = nil) {
        self.id = id ?? UUID()
        self.title = title
        self.tags = tags
        switch inspirationContent {
            case .text(let text):
                self.textContent = text
                self.audioContent = nil
                self.imageContent = nil
                self.linkContent = nil
            case .image(let data):
                self.textContent = nil
                self.audioContent = nil
                self.imageContent = data
                self.linkContent = nil
            case .cameraPhoto(let data):
                self.textContent = nil
                self.audioContent = nil
                self.imageContent = data
                self.linkContent = nil
            case .audio(let data):
                self.textContent = nil
                self.audioContent = data
                self.imageContent = nil
                self.linkContent = nil
            case .link(let url):
                self.textContent = nil
                self.audioContent = nil
                self.imageContent = nil
                self.linkContent = url.absoluteString
            }
    }
}

