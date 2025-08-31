//
//  MapKitappApp.swift
//  MapKitapp
//
//  Created by Mario Abraham Ochoa Tovar on 27/08/25.
//

import SwiftUI

@main
struct MapKitappApp: App {
    @StateObject var manager = LocationManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(manager)
        }
    }
}
