//
//  LispireApp.swift
//  Lispire
//
//  Created by ALINE FERNANDA PONZANI on 23/09/25.
//

import SwiftUI
import SwiftData
@main
struct LispireApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Inspiration.self,
            Tag.self,
            Book.self,
            Chapter.self,
            BookDescription.self,
            Topic.self,
            Persona.self,
        ])
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            cloudKitDatabase: .private("iCloud.alineponzani.Lispire")
        )
        do {
            return try ModelContainer(
                for: schema,
                configurations: [modelConfiguration]
            )
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
