//
//  ContentView-ViewModel.swift
//  Bucket List
//
//  Created by Anmol Rastogi on 12/05/26.
//

import CoreLocation
import Foundation
import MapKit
import Observation
import SwiftUI
import LocalAuthentication

extension ContentView {
    @Observable
    class ViewModel {
        private(set) var locations: [Location]
        var selectedPlace: Location?
        let savePath = "SavedPlaces"
        var isUnlocked = false
        var authenticationErrorMessage = ""
        var showingAuthenticationError = false

        init() {
            do {
                locations = try FileManager.default.load(savePath)
            } catch {
                locations = []
            }
        }

        func addLocation(at point: CLLocationCoordinate2D) {
            let newLocation = Location(
                id: UUID(),
                name: "New location",
                description: "",
                latitude: point.latitude,
                longitude: point.longitude
            )
            locations.append(newLocation)
            save()
        }

        func update(location: Location) {
            guard let selectedPlace else { return }

            if let index = locations.firstIndex(of: selectedPlace) {
                locations[index] = location
            }
            save()
        }
        
        func save() {
            FileManager.default.save(locations, to: savePath)
        }
        
        func authenticate() {
            let context = LAContext()
            var error: NSError?

            if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
                let reason = "Please authenticate yourself to unlock your places."

                context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, authenticationError in
                    Task { @MainActor in
                        if success {
                            self.isUnlocked = true
                        } else {
                            self.showAuthenticationError(authenticationError)
                        }
                    }
                }
            } else {
                showAuthenticationError(error)
            }
        }

        private func showAuthenticationError(_ error: Error?) {
            authenticationErrorMessage = error?.localizedDescription ?? "Unable to authenticate with biometrics."
            showingAuthenticationError = true
        }
    }
}
