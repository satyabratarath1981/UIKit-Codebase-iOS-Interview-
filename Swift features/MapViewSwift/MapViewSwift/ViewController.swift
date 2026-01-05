//
//  ViewController.swift
//  MapViewSwift
//
//  Created by Satyabrata Rath on 25/04/25.
//

//Explanation of the Steps:
//    1.    Map View Setup: Created a map view with compass, scale, and user location toggles.
//    2.    Location Authorization: Handled location permissions for both foreground and background.
//    3.    Geofencing: Added geofencing functionality to monitor location entries and exits.
//    4.    Location Search: Added a search bar that allows users to search for places and view the results on the map.
//    5.    Annotations: Added custom markers and a callout with detailed information.

import UIKit
import MapKit
import CoreLocation

class ViewController: UIViewController, UISearchBarDelegate {

    // 1. Create Map View
    let mapView: MKMapView = {
        let map = MKMapView()
        map.showsCompass = true // ✅ Show compass
        map.showsScale = true
        map.showsUserLocation = false // Enable after permission granted
        return map
    }()

    // 2. Initialize location manager
    let locationManager = CLLocationManager()
    let scale: CLLocationDistance = 300 // Define zoom scale

    // 3. Variable to store geofencing region
    var monitoredRegion: CLCircularRegion?

    override func viewDidLoad() {
        super.viewDidLoad()
        setMapConstraints()  // Setup map constraints
        setupMapView()       // Setup map features and UI elements

        // 4. Setup location manager delegate and request location updates
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest

        checkLocationAuthorizationStatus()  // Check location authorization
    }

    // 5. Setup map view and additional UI components
    private func setupMapView() {
        mapView.delegate = self

        // 📍 Long-press to drop a pin
        let longPress = UILongPressGestureRecognizer(target: self, action: #selector(handleLongPress(_:)))
        mapView.addGestureRecognizer(longPress)

        // 🧭 User tracking button
        let trackingButton = MKUserTrackingButton(mapView: mapView)
        trackingButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(trackingButton)
        NSLayoutConstraint.activate([
            trackingButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            trackingButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50)
        ])

        // 🗺 Map type segmented control
        let segmentedControl = UISegmentedControl(items: ["Standard", "Satellite", "Hybrid"])
        segmentedControl.selectedSegmentIndex = 0
        segmentedControl.addTarget(self, action: #selector(mapTypeChanged(_:)), for: .valueChanged)
        segmentedControl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(segmentedControl)
        NSLayoutConstraint.activate([
            segmentedControl.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            segmentedControl.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])

        // 🔍 Search Bar for location search
        let searchBar = UISearchBar()
        searchBar.placeholder = "Search for a place"
        searchBar.delegate = self
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(searchBar)
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: segmentedControl.bottomAnchor, constant: 12),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
    }

    // 6. Set map view constraints to fill the screen
    private func setMapConstraints() {
        view.addSubview(mapView)
        mapView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            mapView.topAnchor.constraint(equalTo: view.topAnchor),
            mapView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            mapView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mapView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    // 7. Center map on a given coordinate
    private func centerView(on coordinate: CLLocationCoordinate2D) {
        let region = MKCoordinateRegion(center: coordinate, latitudinalMeters: scale, longitudinalMeters: scale)
        mapView.setRegion(region, animated: true)
    }

    // 8. Check and request location authorization
    private func checkLocationAuthorizationStatus() {
        switch locationManager.authorizationStatus {
        case .notDetermined:
            locationManager.requestAlwaysAuthorization()  // Changed to always authorization for geofencing
        case .authorizedWhenInUse, .authorizedAlways:
            mapView.showsUserLocation = true
            locationManager.startUpdatingLocation()
        case .restricted, .denied:
            print("Location access denied or restricted.")
        @unknown default:
            break
        }
    }

    // 9. Handle long press to drop a pin and set up geofence
    @objc private func handleLongPress(_ gesture: UILongPressGestureRecognizer) {
        if gesture.state == .began {
            let touchPoint = gesture.location(in: mapView)
            let coordinate = mapView.convert(touchPoint, toCoordinateFrom: mapView)

            // 10. Add pin annotation
            let annotation = MKPointAnnotation()
            annotation.coordinate = coordinate
            annotation.title = "Dropped Pin"
            annotation.subtitle = "Lat: \(coordinate.latitude), Lon: \(coordinate.longitude)"
            mapView.addAnnotation(annotation)

            // 11. Set up geofence for this location
            if let oldRegion = monitoredRegion {
                locationManager.stopMonitoring(for: oldRegion)
            }
            let regionRadius = 100.0 // meters
            let region = CLCircularRegion(center: coordinate, radius: regionRadius, identifier: "Geofence")
            region.notifyOnEntry = true
            region.notifyOnExit = true
            monitoredRegion = region
            locationManager.startMonitoring(for: region)
        }
    }

    // 12. Handle geofence entry and exit
    func locationManager(_ manager: CLLocationManager, didEnterRegion region: CLRegion) {
        showGeofenceAlert(message: "📍 You entered the geofenced region.")
    }

    func locationManager(_ manager: CLLocationManager, didExitRegion region: CLRegion) {
        showGeofenceAlert(message: "🚪 You exited the geofenced region.")
    }

    private func showGeofenceAlert(message: String) {
        let alert = UIAlertController(title: "Geofence Triggered", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    // 13. Handle map type change
    @objc private func mapTypeChanged(_ sender: UISegmentedControl) {
        switch sender.selectedSegmentIndex {
        case 0:
            mapView.mapType = .standard
        case 1:
            mapView.mapType = .satellite
        case 2:
            mapView.mapType = .hybrid
        default:
            break
        }
    }

    // 14. Handle location search
    @objc internal func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        guard let searchText = searchBar.text, !searchText.isEmpty else { return }

        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = searchText

        let search = MKLocalSearch(request: request)
        search.start { [weak self] response, error in
            if let error = error {
                print("Search error: \(error.localizedDescription)")
                return
            }

            guard let mapItem = response?.mapItems.first else {
                print("No results found.")
                return
            }

            self?.dropPin(for: mapItem)
        }

        searchBar.resignFirstResponder()  // Dismiss the keyboard
    }

    private func dropPin(for mapItem: MKMapItem) {
        // Remove previous annotations
        mapView.removeAnnotations(mapView.annotations)

        // Add pin at the searched location
        let annotation = MKPointAnnotation()
        annotation.coordinate = mapItem.placemark.coordinate
        annotation.title = mapItem.name
        annotation.subtitle = mapItem.placemark.title
        mapView.addAnnotation(annotation)

        // Zoom into the new location
        let region = MKCoordinateRegion(center: mapItem.placemark.coordinate, latitudinalMeters: scale, longitudinalMeters: scale)
        mapView.setRegion(region, animated: true)
    }
}

// MARK: - CLLocationManagerDelegate
extension ViewController: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        checkLocationAuthorizationStatus()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.last {
            centerView(on: location.coordinate)

            // 📍 Add a pin at user's current location (once)
            let annotation = MKPointAnnotation()
            annotation.coordinate = location.coordinate
            annotation.title = "You are here"
            mapView.addAnnotation(annotation)

            locationManager.stopUpdatingLocation()
        }
    }
}

// MARK: - MKMapViewDelegate
extension ViewController: MKMapViewDelegate {
    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        if annotation is MKUserLocation {
            return nil
        }

        let identifier = "Marker"
        var view = mapView.dequeueReusableAnnotationView(withIdentifier: identifier) as? MKMarkerAnnotationView
        if view == nil {
            view = MKMarkerAnnotationView(annotation: annotation, reuseIdentifier: identifier)
            view?.canShowCallout = true
            view?.markerTintColor = .systemBlue
            view?.glyphText = "📍"

            // ✅ Add a detail disclosure button
            let detailButton = UIButton(type: .detailDisclosure)
            view?.rightCalloutAccessoryView = detailButton

            // Optional: Add a custom left image
            let imageView = UIImageView(image: UIImage(systemName: "map"))
            imageView.tintColor = .gray
            view?.leftCalloutAccessoryView = imageView
        } else {
            view?.annotation = annotation
        }

        return view
    }

    func mapView(_ mapView: MKMapView, annotationView view: MKAnnotationView, calloutAccessoryControlTapped control: UIControl) {
        guard let annotation = view.annotation else { return }

        let alert = UIAlertController(
            title: annotation.title ?? "Pin",
            message: "Coordinates: \(annotation.coordinate.latitude), \(annotation.coordinate.longitude)",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
