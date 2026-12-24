//
//  FintechEasyApp.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 21/12/26.
//

import SwiftUI
import CoreData

@main
struct FintechEasyApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
           // AppRootView()
            
            Splash()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
             
        }
    }
}
