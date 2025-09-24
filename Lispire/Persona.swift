//
//  Persona.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 24/09/25.
//

import Foundation
import SwiftData

enum PersonType: String, Codable {
    case protagonist
    case dynamic
    case antagonist
    
    var label: String {
        switch self {
            case .protagonist: return "Protagonista"
            case .dynamic: return "Dinâmico"
            case .antagonist: return "Antagonista"
        }
    }
}

@Model
final class Persona: Identifiable {
    var id: UUID = UUID()
    var name: String = ""
    var personType: PersonType = PersonType.protagonist
    var details: String? = ""
    
    var book: Book?
    
    init(id: UUID = UUID(), name: String, personType: PersonType, details: String? = nil) {
        self.id = id
        self.name = name
        self.personType = personType
        self.details = details
    }
}
