//  LocDirectionsView.swift
//  MIT Connect

//  Created by Dhruv Gupta on 08/11/22.

import MapKit
import SwiftUI

struct LocDirectionsView: UIViewRepresentable {
    @EnvironmentObject var model: ViewModel
    var loc: Location

    var start: CLLocationCoordinate2D {
        return model.locationManager.location?.coordinate ?? CLLocationCoordinate2D()
    }

    var end: CLLocationCoordinate2D {
        return CLLocationCoordinate2D(latitude: loc.locationLat!, longitude: loc.locationLong!)
    }

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.delegate = context.coordinator
        mapView.showsUserLocation = true
        mapView.setUserTrackingMode(.followWithHeading, animated: true)
        let request = MKDirections.Request()

        request.source = MKMapItem(placemark: MKPlacemark(coordinate: start))
        request.destination = MKMapItem(placemark: MKPlacemark(coordinate: end))
        let directions = MKDirections(request: request)

        // Calc Route
        directions.calculate { response, error in
            if error == nil && response != nil {
                for route in response!.routes {
                    // Plot the route on the map
                    mapView.addOverlay(route.polyline)
                    mapView.setVisibleMapRect(route.polyline.boundingMapRect, edgePadding: UIEdgeInsets(top: 100, left: 100, bottom: 100, right: 100), animated: true)
                }
            }
        }

        let annotation = MKPointAnnotation()
        annotation.coordinate = end
        annotation.title = loc.locationName
        mapView.addAnnotation(annotation)

        return mapView
    }

    func updateUIView(_: MKMapView, context _: Context) {}

    static func dismantleUIView(_ mapView: MKMapView, coordinator _: ()) {
        mapView.removeAnnotations(mapView.annotations)
        mapView.removeOverlays(mapView.overlays)
    }

    func makeCoordinator() -> Coordinator {
        return Coordinator()
    }

    class Coordinator: NSObject, MKMapViewDelegate {
        func mapView(_: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
            let renderer = MKPolylineRenderer(polyline: overlay as! MKPolyline)
            renderer.lineWidth = 5
            renderer.strokeColor = .blue
            return renderer
        }
    }
}
