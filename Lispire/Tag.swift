//
//  Tag.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 23/09/25.
//

import Foundation
import SwiftData

@Model
final class Tag: Identifiable {
    var id: UUID = UUID()
    var name: String = ""
    var color: String?
    
    // Inverso do relacionamento - TORNAR OPCIONAIS
    var inspirations: [Inspiration]? // Opcional para CloudKit
    var chapters: [Chapter]? // Opcional para CloudKit

    init(id: UUID = UUID(), name: String, color: String? = nil) {
        self.id = id
        self.name = name
        self.color = color
    }
}
