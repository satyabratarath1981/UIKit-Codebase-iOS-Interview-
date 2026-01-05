//
//  ViewController.swift
//  CombineFrameworkWithCoreLocation
//
//  Created by Satyabrata Rath on 17/01/25.
//

import UIKit
import Combine
import CoreLocation

class LocationViewController: UIViewController, CLLocationManagerDelegate {
    private var cancellables = Set<AnyCancellable>()
    private let locationManager = CLLocationManager()
    private let locationLabel = UILabel()
    private let locationSubject = PassthroughSubject<CLLocation, Never>()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupLocationManager()
    }

    private func setupUI() {
        view.backgroundColor = .white
        locationLabel.text = "Location: Unknown"
        locationLabel.textAlignment = .center
        locationLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(locationLabel)

        NSLayoutConstraint.activate([
            locationLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            locationLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func setupLocationManager() {
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.startUpdatingLocation()

        locationSubject
            .map { "Lat: \($0.coordinate.latitude), Lon: \($0.coordinate.longitude)" }
            .assign(to: \.text, on: locationLabel)
            .store(in: &cancellables)
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.last {
            locationSubject.send(location)
        }
    }
}
