//
//  MapView.swift
//  MapKitapp
//
//  Created by Mario Abraham Ochoa Tovar on 27/08/25.
//

import SwiftUI
import Observation
import MapKit

struct MapView: View {
    
    @Bindable var viewModel: MapViewModel
    @State var showErrorAlert = false
    @State var lookAroundViewIsExpanded = false
    
    init(viewModel: MapViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        ZStack {

            mapView
            if viewModel.lookAroundScence != nil {
                lookAroundPreviewView
            }
            
            
        }.alert(isPresented: $showErrorAlert) {
            Alert(title: Text("Mensaje importante"), message: Text("Unexpected is happen"), dismissButton: .default(Text("Got it")))
        }
    }
    
    
    var mapView: some View {
        Map(position: $viewModel.cameraPosition, selection: $viewModel.mapSelection) {
             UserAnnotation()
            
            if let route = viewModel.route {
                if let coordinate = viewModel.destinationCoordinate {
                    Annotation("Destination", coordinate: coordinate) {
                        AnimatedMarker(systemName: "mappin.circle.fill", imageColor: .red, backgroundColor: .clear)
                    }.annotationTitles(.hidden)
                }
                
                MapPolyline(route.polyline)
                    .stroke(.red, lineWidth: 7)
            }
            
            if viewModel.lookAroundScence != nil {
                if let coordinate = viewModel.viewingRegion?.center {
                    Annotation("Library", coordinate: coordinate) {
                        AnimatedMarker(systemName: "binoculars.fill", imageColor: .blue, backgroundColor: .clear)
                    }.annotationTitles(.hidden)
                }
            }
            
        }.mapStyle(viewModel.mapStyle.toMapStyle())
            .onMapCameraChange { ctx in
                viewModel.viewingRegion = ctx.region
            }
            .overlay(alignment: .topTrailing) {
                topTrailingOverlayView
            }
            .overlay(alignment: .bottomTrailing) {
                bottomTrailingOverlaView
            }
            .overlay(alignment: .bottomLeading) {
                if !viewModel.routeDisplaying {
                    bottomLeadingOverlayView
                }
            }
            .safeAreaInset(edge: .bottom) {
                if viewModel.routeDisplaying {
                    endRouteButtonView
                }
            }
            .onTapGesture {
                if !viewModel.routeDisplaying {
                    Task {
                        // Podria recibir info de texfields
                        await viewModel.calculateRoute(from: viewModel.location?.coordinate, to: viewModel.viewingRegion?.center)
                    }
                }
            }
    }
}

extension MapView {
    var lookAroundPreviewView: some View {
        VStack {
            LookAroundPreview(scene: $viewModel.lookAroundScence)
                .frame(height: lookAroundViewIsExpanded ? UIScreen.main.bounds.height - 32: 300)
                .animation(.easeInOut, value: viewModel.lookAroundScence)
                .overlay(alignment: .topTrailing, content: {
                    VStack {
                        IconView(systemName: "xmark.circle.fill")
                            .onTapGesture {
                                Task {
                                    viewModel.lookAroundScence = nil
                                    lookAroundViewIsExpanded = false
                                }
                            }
                        
                        IconView(systemName: lookAroundViewIsExpanded ? "arrow.down.right.and.arrow.up.left" : "arrow.up.backward.and.arrow.down.forward")
                            .frame(width: 62, height: 46)
                            .onTapGesture {
                                Task {
                                    lookAroundViewIsExpanded.toggle()
                                }
                            }
                    }.padding(.vertical)
                }).padding(.horizontal, 4)
            Spacer()
        }
    }
}
