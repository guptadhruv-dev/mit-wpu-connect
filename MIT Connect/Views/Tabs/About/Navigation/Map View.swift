//  MapView.swift
//  MIT Connect

//  Created by Dhruv Gupta on 08/11/22.

import MapKit
import SwiftUI

struct MapView: UIViewRepresentable {
    @EnvironmentObject var model: ViewModel
    @Binding var selectedLocation: Location?

    var locations: [MKPointAnnotation] {
        var annotations = [MKPointAnnotation]()

        for loc in model.locations {
            let ann = MKPointAnnotation()
            ann.coordinate = CLLocationCoordinate2D(latitude: loc.locationLat!, longitude: loc.locationLong!)
            ann.title = loc.locationName

            annotations.append(ann)
        }
        return annotations
    }

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.directionalLayoutMargins = NSDirectionalEdgeInsets(top: 0, leading: 0, bottom: 25, trailing: 0)
        mapView.delegate = context.coordinator

        // Show user's location
        mapView.showsUserLocation = true
        if model.authorizationState != .notDetermined || model.authorizationState != .restricted || model.authorizationState != .denied {
            mapView.userTrackingMode = .followWithHeading
        } else {
            model.locationManager.requestWhenInUseAuthorization()
        }

        // TODO: - Set the region

        return mapView
    }

    func updateUIView(_ mapView: MKMapView, context _: Context) {
        // Remove the annotations
        mapView.removeAnnotations(mapView.annotations)

        // Add the ones based upon arrary of businesses
        mapView.showAnnotations(locations, animated: true)
    }

    static func dismantleUIView(_ mapView: MKMapView, coordinator _: ()) {
        mapView.removeAnnotations(mapView.annotations)
    }

    // MARK: - Coordinator Class

    func makeCoordinator() -> Coordinator {
        return Coordinator(parentMapView: self)
    }

    class Coordinator: NSObject, MKMapViewDelegate {
        var parentMapView: MapView

        init(parentMapView: MapView) {
            self.parentMapView = parentMapView
        }

        func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
            if annotation is MKUserLocation {
                return nil
            }

            var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: "connect")
            if annotationView == nil {
                annotationView = MKMarkerAnnotationView(annotation: annotation, reuseIdentifier: "connect")
                annotationView!.canShowCallout = true
                annotationView!.rightCalloutAccessoryView = UIButton(type: .detailDisclosure)
                return annotationView
            } else {
                annotationView!.annotation = annotation
                return annotationView
            }
        }

        func mapView(_: MKMapView, annotationView view: MKAnnotationView, calloutAccessoryControlTapped _: UIControl) {
            for loc in parentMapView.model.locations {
                if loc.locationName == view.annotation!.title {
                    parentMapView.selectedLocation = loc
                }
            }
        }
    }
}
