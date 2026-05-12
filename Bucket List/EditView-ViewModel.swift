//
//  EditView-ViewModel.swift
//  Bucket List
//
//  Created by Anmol Rastogi on 12/05/26.
//

import CoreLocation
import Foundation
import MapKit
import Observation
import SwiftUI

extension EditView {
    @Observable
    class ViewModel {
        var name: String
        var description: String
        var loadingState = LoadingState.loading
        var pages = [Page]()
        var location: Location
        var onSave: (Location) -> Void
        
        init(location: Location, onSave: @escaping (Location) -> Void) {
            self.name = location.name
            self.description = location.description
            self.location = location
            self.onSave = onSave
        }
        
        func saveLocation() {
            var newLocation = location
            newLocation.id = UUID()
            newLocation.name = name.trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            newLocation.description = description.trimmingCharacters(
                in: .whitespacesAndNewlines
            )

            onSave(newLocation)
        }

        func getURL() -> URLComponents {
            var components = URLComponents()
            components.scheme = "https"
            components.host = "en.wikipedia.org"
            components.path = "/w/api.php"
            components.queryItems = [
                URLQueryItem(
                    name: "ggscoord",
                    value: "\(location.latitude)|\(location.longitude)"
                ),
                URLQueryItem(name: "action", value: "query"),
                URLQueryItem(
                    name: "prop",
                    value: "coordinates|pageimages|pageterms"
                ),
                URLQueryItem(name: "colimit", value: "50"),
                URLQueryItem(name: "piprop", value: "thumbnail"),
                URLQueryItem(name: "pithumbsize", value: "500"),
                URLQueryItem(name: "pilimit", value: "50"),
                URLQueryItem(name: "wbptterms", value: "description"),
                URLQueryItem(name: "generator", value: "geosearch"),
                URLQueryItem(name: "ggsradius", value: "10000"),
                URLQueryItem(name: "ggslimit", value: "50"),
                URLQueryItem(name: "format", value: "json"),
            ]

            return components
        }

        func fetchNearbyPlaces() async {
            guard let url = getURL().url else {
                print("Bad URL: \(getURL().url?.absoluteString ?? "Unknown URL")")
                return
            }

            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                let items = try JSONDecoder().decode(Result.self, from: data)

                pages = items.query.pages.values.sorted()
                loadingState = .loaded
            } catch {
                loadingState = .failed
            }
        }
    }
}
