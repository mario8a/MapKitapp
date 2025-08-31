//
//  LocationManager.swift
//  MapKitapp
//
//  Created by Mario Abraham Ochoa Tovar on 27/08/25.
//

import Foundation
import MapKit

class LocationManager: NSObject, CLLocationManagerDelegate, ObservableObject {
    private var locationManager: CLLocationManager?
    
    @Published var region: MKCoordinateRegion?
    @Published var location: CLLocation?
    @Published var error: Error?
    
    override init() {
        super.init()
        requestLocation()
    }
    
    func requestLocation() {
        locationManager = CLLocationManager()
        locationManager?.delegate = self
        locationManager?.desiredAccuracy = kCLLocationAccuracyBest
    }
    
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        switch status {
            case .notDetermined:
                locationManager?.requestWhenInUseAuthorization()
        default:
            locationManager?.requestLocation()
        }
    }
    
    // Me avisa cuando se actualizo la localizacion del usuario y me va dar un array de location
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.last {
            let span = MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
            let region = MKCoordinateRegion(center: location.coordinate, span: span)
            self.region = region
            self.location = location
        }
    }
    // Ej de uso: Cuando no tenga internet
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        // Handle this error
        self.error = error
    }
}
