//
//  HomeView.swift
//  MapKitapp
//
//  Created by Mario Abraham Ochoa Tovar on 27/08/25.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var manager: LocationManager
    
    var body: some View {
        if let location = manager.location,
           let region = manager.region {
            MapView(viewModel: MapViewModel(location: location, region: region))
        } else {
            ProgressView()
        }
        
    }
}

#Preview {
    HomeView()
}
