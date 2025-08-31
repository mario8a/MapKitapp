//
//  MapViewComponents.swift
//  MapKitapp
//
//  Created by Mario Abraham Ochoa Tovar on 30/08/25.
//

import SwiftUI

extension MapView {
    var topTrailingOverlayView: some View {
        VStack(spacing: -5) {
            IconView(systemName: "map.fill")
                .onTapGesture {
                    self.viewModel.mapStyle = viewModel.mapStyle.toggle()
                }
            
            if viewModel.isLoading {
                ProgressView()
                    .font(.title3)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .frame(width: 44, height: 46)
                            .foregroundColor(.init(.systemBackground))
                    )
                    .padding()
            } else {
                IconView(systemName: "location.fill")
                    .onTapGesture {
                        withAnimation {
                            viewModel.cameraPosition = .region(viewModel.region)
                        }
                    }
            }
        }
    }
}

// Marl -bottom trailling overlay view
extension MapView {
    var bottomTrailingOverlaView: some View {
        HStack(spacing: -10) {
            IconView(systemName: "sun.min.fill", imageColor: .yellow)
                .offset(x: -10)
            Text("14º")
                .foregroundColor(.init(.gray))
                .font(.title3)
                .offset(x: 13)
        }.background(
            RoundedRectangle(cornerRadius: 10)
                .frame(width: 62, height: 46)
                .foregroundColor(.init(.systemBackground))
        ).offset(y: -100)
    }
}

extension MapView {
    var bottomLeadingOverlayView: some View {
        IconView(systemName: "binoculars.fill")
            .frame(width: 62, height: 46)
            .offset(y: -100)
            .onTapGesture {
                Task {
                    guard let coordinate = viewModel.viewingRegion?.center else {
                        showErrorAlert = true
                        return
                    }
                    await viewModel.fetchLookAroundPreview(coordinate: coordinate)
                    viewModel.isLoading = false
                }
            }
    }
}

extension MapView {
    var endRouteButtonView: some View {
        Button("End route") {
            withAnimation(.snappy) {
                viewModel.resetRoute()
                if let coordinate = viewModel.mapSelection?.placemark.coordinate {
                    viewModel.cameraPosition = .region(.init(center: coordinate, latitudinalMeters: 1000, longitudinalMeters: 1000))
                }
            }
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle())
        .padding(.vertical, 12)
        .background(.red.gradient, in: .rect(cornerRadius: 15))
        .padding()
        .background(.ultraThinMaterial)
    }
}



