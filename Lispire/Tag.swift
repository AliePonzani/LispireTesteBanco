//
//  Tag.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 23/09/25.
//

import Foundation
import SwiftData
import SwiftUI

extension Color {
    init(hex: String) {
        let r, g, b, a: Double

        var hexColor = hex
        if hex.hasPrefix("#") {
            hexColor = String(hex.dropFirst())
        }

        if let intVal = UInt32(hexColor, radix: 16) {
            r = Double((intVal >> 24) & 0xFF) / 255
            g = Double((intVal >> 16) & 0xFF) / 255
            b = Double((intVal >> 8) & 0xFF) / 255
            a = Double(intVal & 0xFF) / 255
        } else {
            r = 0.5; g = 0.5; b = 0.5; a = 1.0
        }

        self.init(.sRGB, red: r, green: g, blue: b, opacity: a)
    }
}

@Model
final class Tag: Identifiable {
    var id: UUID = UUID()
    var name: String = ""
    var color: String?
    
    // Inverso do relacionamento - TORNAR OPCIONAIS
    var inspirations: [Inspiration]? // Opcional para CloudKit
    var chapters: [Chapter]? // Opcional para CloudKit

    init(id: UUID = UUID(), name: String, color: Color? = nil) {
        self.id = id
        self.name = name
        
        let uiColor = UIColor(color ?? .gray)
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        uiColor.getRed(&red, green: &green, blue: &blue, alpha: &alpha)
        let hexString = String(format: "#%02X%02X%02X%02X",
                               Int(red * 255),
                               Int(green * 255),
                               Int(blue * 255),
                               Int(alpha * 255))
        
        self.color = hexString
    }
    
    func stringToColor() -> Color {
        return Color(hex: self.color ?? "#DDDDDD")
    }
}
