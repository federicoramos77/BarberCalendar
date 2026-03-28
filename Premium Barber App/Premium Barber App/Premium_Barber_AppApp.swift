//
//  Premium_Barber_AppApp.swift
//  Premium Barber App
//
//  Created by Federico Ramos on 27.03.26.
//

import SwiftUI

@main
struct Premium_Barber_AppApp: App {
    init() {
        FontRegistration.registerFonts()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}
