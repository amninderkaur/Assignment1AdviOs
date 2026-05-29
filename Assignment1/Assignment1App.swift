//
//  Assignment1App.swift
//  Assignment1
//
//  Created by Amninder Kaur on 2026-05-29.
//

import SwiftUI

@main
struct Assignment1App: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
