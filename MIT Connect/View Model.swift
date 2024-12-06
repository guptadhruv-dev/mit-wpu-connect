//  ViewModel.swift
//  MIT Connect

//  Created by Dhruv Gupta on 23/09/22.

import CoreLocation
import EventKit
import FirebaseAuth
import FirebaseFirestore
import FirebaseStorage
import Foundation
import Network
import SwiftUI
import UIKit

class ViewModel: NSObject, ObservableObject, CLLocationManagerDelegate {
    // MARK: - Initaliser

    let db = Firestore.firestore()
    let storage = Storage.storage().reference()

    override init() {
        super.init()
        locationManager.delegate = self

        Auth.auth().addStateDidChangeListener { _, user in
            if user != nil {
                self.userIsLoggedIn.toggle()
            }
        }

        fetchAnnouncements {
            DispatchQueue.main.async {
                self.announcements.sort(by: self.announcementSorter)
                self.fetchChannels()
            }
        }

        fetchCommunities { communities in
            DispatchQueue.main.async {
                self.communities = communities
                self.communities.sort(by: self.communitiesSorter)
                self.searchfilteredCommunities = self.communities
            }
        }

        fetchEvents {
            DispatchQueue.main.async {
                self.events.sort(by: self.eventSorter)
                self.searchfilteredEvents = self.events
            }
        }

        DispatchQueue.main.async {
            self.fetchLocs()
        }

        if authorizationState == .denied || authorizationState == .notDetermined || authorizationState == .restricted {
            locationManager.requestWhenInUseAuthorization()
        }
    }

    // MARK: - Authentication

    @Published var userIsLoggedIn = false

    func login(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { _, error in
            guard error != nil else {
                return
            }
        }
    }

    func logout() {
        do {
            try Auth.auth().signOut()
            userIsLoggedIn = false
        } catch {
            return
        }
    }

    // MARK: - Storage

    func uploadImageToStorage(image: UIImage, address: String, imageName: String, _ completion: @escaping (_ img: String?) -> Void) {
        var outputURL: String?

        guard let imageData = image.jpegData(compressionQuality: 0.5) else {
            print("Failed to convert image to data")
            return
        }

        // Create a reference to the image in Firebase Storage
        let imageRef = storage.child("\(address.replacingOccurrences(of: " ", with: "").replacingOccurrences(of: "'", with: ""))/\(imageName.replacingOccurrences(of: " ", with: "").replacingOccurrences(of: "'", with: "")).jpg")

        // Upload the image to Firebase Storage
        imageRef.putData(imageData, metadata: nil) { metadata, error in
            guard metadata != nil else {
                print("Error uploading image: \(error?.localizedDescription ?? "unknown error")")
                completion(outputURL)
                return
            }

            // Fetch the download URL of the uploaded image
            imageRef.downloadURL { url, error in
                guard let downloadURL = url else {
                    print("Error fetching download URL: \(error?.localizedDescription ?? "unknown error")")
                    completion(outputURL)
                    return
                }
                outputURL = downloadURL.absoluteString
                completion(outputURL)
            }
        }
    }

    func uploadCommunity(_ community: Community, completion: @escaping () -> Void) {
        do {
            _ = try db.collection("Communities").addDocument(from: community)
            completion()
        } catch {}
    }

    func uploadCommunityData(_ community: Community, userWantsTheme: Bool, userWantsDMLogo: Bool, CoverImage: UIImage, LMLogo: UIImage, DMLogo: UIImage, primary: Color, background: Color, completion: @escaping (_ community: Community) -> Void) {
        var community = community
        if userWantsTheme {
            community.theme = ["", ""]
            if community.theme != nil {
                community.theme![0] = "#\(colorToHex(primary))"
                community.theme![1] = "#\(colorToHex(background))"
            }
        }
        uploadImageToStorage(image: CoverImage, address: "Communities/\(community.name)", imageName: "Cover Image") { img in
            community.coverImage = img!
            self.uploadImageToStorage(image: LMLogo, address: "Communities/\(community.name)", imageName: "Light Mode Logo") { img in
                community.logo[0] = img!
                if userWantsDMLogo {
                    self.uploadImageToStorage(image: DMLogo, address: "Communities/\(community.name)", imageName: "Dark Mode Logo") { img in
                        community.logo[1] = img!
                        completion(community)
                    }
                } else {
                    completion(community)
                }
            }
        }
    }

    func uploadEvent(_ event: Event, completion: @escaping () -> Void) {
        do {
            _ = try db.collection("Events").addDocument(from: event)
            completion()
        } catch {}
    }

    func uploadEventData(_ event: Event, userWantsTheme: Bool, image: UIImage, primary: Color, background: Color, completion: @escaping (_ event: Event) -> Void) {
        var event = event
        if userWantsTheme {
            event.theme = ["", ""]
            if event.theme != nil {
                event.theme![0] = "#\(colorToHex(primary))"
                event.theme![1] = "#\(colorToHex(background))"
            }
        }
        uploadImageToStorage(image: image, address: "Events/\(event.title)", imageName: event.title) { img in
            event.image = img!
            completion(event)
        }
    }

    // MARK: - Reminders

    let store = EKEventStore()
    func setReminder(event: Event, completed: @escaping () -> Void) {
        store.requestAccess(to: .reminder) { granted, error in
            if error != nil {
                return
            }
            if granted {
                guard let calendar = self.store.defaultCalendarForNewReminders() else { return }
                let newReminder = EKReminder(eventStore: self.store)
                newReminder.calendar = calendar
                let dueDate = event.date
                newReminder.dueDateComponents = Calendar.current.dateComponents([.year, .month, .day], from: dueDate)
                newReminder.notes = event.title
                newReminder.title = event.subtitle
                try! self.store.save(newReminder, commit: true)
                completed()
            }
        }
    }

    // MARK: -

    // MARK: Location Properties

    @Published var authorizationState = CLAuthorizationStatus.notDetermined
    @Published var searchfilteredLocations = [Location]()
    @Published var locationManager = CLLocationManager()
    @Published var userCity: CLPlacemark?
    var locations = [Location]()

    // MARK: Location Functions

    func locationManagerDidChangeAuthorization(_: CLLocationManager) {
        // Update the authorizationState property
        authorizationState = locationManager.authorizationStatus

        if locationManager.authorizationStatus == CLAuthorizationStatus.authorizedAlways ||
            locationManager.authorizationStatus == CLAuthorizationStatus.authorizedWhenInUse
        {
            // Start geolocating the user, after we get the permission
            locationManager.startUpdatingLocation()
        } else if locationManager.authorizationStatus == CLAuthorizationStatus.denied {
            locationManager.requestWhenInUseAuthorization()
        }
    }

    func locationManager(_: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        // Give us the location continously
        let userLocation = locations.first
        if userLocation != nil {
            // Stop requesting the location after we get it once
            locationManager.stopUpdatingLocation()

            // Get user's city
            let geocoder = CLGeocoder()
            geocoder.reverseGeocodeLocation(userLocation!) { placemarks, error in
                if error == nil && placemarks != nil {
                    // Take the first placemark
                    self.userCity = placemarks!.first
                }
            }
        }
    }

    func filterLocs(filterBy: String) {
        if filterBy == "" {
            DispatchQueue.main.async {
                self.searchfilteredLocations = self.locations
            }

        } else {
            DispatchQueue.main.async {
                self.searchfilteredLocations = self.locations.filter { loc in
                    var output = false
                    if loc.locationKeywords != nil {
                        let comps = loc.locationKeywords!.lowercased().components(separatedBy: " ")
                        for comp in comps {
                            if comp.hasPrefix(filterBy.lowercased().replacingOccurrences(of: " ", with: "")) {
                                output = true
                            }
                        }
                    }

                    if output == false {
                        output = loc.locationName.lowercased().contains(filterBy.lowercased()) || loc.locationDesc.lowercased().contains(filterBy.lowercased())
                            || loc.locationDetailedDesc.lowercased().contains(filterBy.lowercased())
                    }
                    return output
                }
            }
        }
    }

    func fetchLocs() {
        let query = db.collection("Locations")
        query.getDocuments { [self] snapshot, error in
            guard error == nil && snapshot != nil else {
                return
            }
            for doc in snapshot!.documents {
                var loc = try? doc.data(as: Location.self)
                if loc != nil {
                    DispatchQueue.main.async {
                        self.downloadImage(inputURL: loc!.locationImageURL) {
                            DispatchQueue.main.async {
                                loc!.locationLat = loc!.locationCoo!.latitude
                                loc!.locationLong = loc!.locationCoo!.longitude
                                self.locations.append(loc!)
                                self.searchfilteredLocations.append(loc!)
                            }
                        }
                    }
                }
            }
        }
    }

    // MARK: - Image Assets

    var imageAssets = [String: UIImage]()
    func downloadImage(inputURL: String, _ completion: @escaping () -> Void) {
        if let url = URL(string: inputURL) {
            URLSession.shared.dataTask(with: url) { data, _, error in
                if data != nil && error == nil {
                    let image = UIImage(data: data!)
                    self.imageAssets[inputURL] = image
                    completion()

                } else {
                    completion()
                }
            }.resume()
        }
    }

    // MARK: -

    // MARK: Announcements Properties

    @Published var selectedAnnouncement: Announcement?
    var announcements = [Announcement]()
    @Published var filteredAnnouncements = [Announcement]()

    // MARK: Announcements Functions

    func fetchAnnouncements(_ completion: @escaping () -> Void) {
        let query = db.collection("Announcements_Test")
        query.getDocuments { snapshot, error in
            guard error == nil && snapshot != nil else {
                return
            }
            for doc in snapshot!.documents {
                let announcement = try? doc.data(as: Announcement.self)
                if announcement != nil {
                    if announcement!.image != nil {
                        self.announcements.append(announcement!)
                        if self.announcements.count == snapshot!.documents.count {
                            completion()
                        }

                    } else {
                        self.announcements.append(announcement!)
                        if self.announcements.count == snapshot!.documents.count {
                            completion()
                        }
                    }
                }
            }
            completion()
        }
    }

    func uploadAnn(_ announcement: Announcement, completion: @escaping () -> Void) {
        do {
            _ = try db.collection("Announcements_Test").addDocument(from: announcement)
            completion()
        } catch {}
    }

    func announcementSorter(this: Announcement, that: Announcement) -> Bool {
        if this.priority != nil && that.priority != nil {
            return this.priority! <= that.priority!
        } else if this.priority != nil {
            return true
        } else {
            return false
        }
    }

    func announcementFilter() {
        filteredAnnouncements.removeAll()
        if selectedChannels.isEmpty {
            filteredAnnouncements = announcements
        } else {
            for announcement in announcements {
                for channel in announcement.channels {
                    if channelAnnouncement(channel: channel) {
                        if !filteredAnnouncements.contains(announcement) {
                            filteredAnnouncements.append(announcement)
                        }
                    }
                }
            }
        }
        filteredAnnouncements.sort(by: announcementSorter)
    }

    func channelAnnouncement(channel: String) -> Bool {
        for userChannel in selectedChannels {
            if userChannel == channel {
                return true
            }
        }
        return false
    }

    // MARK: -

    // MARK: Communities Properties

    var communities = [Community]()
    @Published var selectedCommunity: Community?
    @Published var searchfilteredCommunities = [Community]()

    // MARK: Communities Functions

    func fetchCommunities(_ completion: @escaping (_ communities: [Community]) -> Void) {
        var communities = [Community]()

        let query = db.collection("Communities")
        query.getDocuments { snapshot, error in
            guard error == nil && snapshot != nil else {
                return
            }

            for doc in snapshot!.documents {
                if let community = try? doc.data(as: Community.self) {
                    communities.append(community)
                }
            }
            completion(communities)
        }
    }

    func filterCommunities(filterBy: String) {
        if filterBy == "" {
            DispatchQueue.main.async {
                self.searchfilteredCommunities = self.communities
            }

        } else {
            DispatchQueue.main.async {
                self.searchfilteredCommunities = self.communities.filter { community in
                    community.name.lowercased().replacingOccurrences(of: " ", with: "").contains(filterBy.lowercased().replacingOccurrences(of: " ", with: "")) || community.caption.lowercased().replacingOccurrences(of: " ", with: "").contains(filterBy.lowercased().replacingOccurrences(of: " ", with: "")) || community.shortDesc.lowercased().replacingOccurrences(of: " ", with: "").contains(filterBy.lowercased().replacingOccurrences(of: " ", with: ""))
                }
            }
        }
    }

    func executiveSorter(this: Executive, that: Executive) -> Bool {
        if this.priority != nil && that.priority != nil {
            return this.priority! <= that.priority!
        } else if this.priority != nil {
            return true
        } else {
            return false
        }
    }

    func communitiesSorter(this: Community, that: Community) -> Bool {
        if this.priority != nil && that.priority != nil {
            return this.priority! <= that.priority!
        } else if this.priority != nil {
            return true
        } else {
            return false
        }
    }

    // MARK: -

    // MARK: Events Properties

    @Published var searchfilteredEvents = [Event]()
    @Published var selectedEvent: Event?
    @Published var events = [Event]()
    @Published var draftEvent: Event?
    @Published var draftSubevents = [Subevent]()

    // MARK: Events Functions

    func fetchEvents(_ completion: @escaping () -> Void) {
        let query = db.collection("Events")
        query.getDocuments { snapshot, error in
            guard error == nil && snapshot != nil else {
                return
            }

            DispatchQueue.main.async {
                for doc in snapshot!.documents {
                    if let event = try? doc.data(as: Event.self) {
                        DispatchQueue.main.async {
                            self.events.append(event)
                            if self.events.count == snapshot!.documents.count {
                                completion()
                            }
                        }
                    }
                }
            }
        }
    }

    func hexToColor(_ hex: String) -> Color? {
        var hex = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()

        if hex.hasPrefix("#") {
            hex.remove(at: hex.startIndex)
        }

        if hex.count != 6 {
            return nil
        }

        var rgbValue: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&rgbValue)

        let red = Double((rgbValue & 0xFF0000) >> 16) / 255.0
        let green = Double((rgbValue & 0x00FF00) >> 8) / 255.0
        let blue = Double(rgbValue & 0x0000FF) / 255.0

        return Color(red: red, green: green, blue: blue)
    }

    func createSubevent(subevent: Subevent, image _: UIImage, reg: String) {
        var subevent = subevent

        if reg != "" {
            subevent.registrationLink = reg
        }

        // Process Image

        // Finally
        draftSubevents.append(subevent)
    }

    func processDraftEvent(content: [String], registrationLink: String, fb: String, insta: String, twit: String, web: String) {
        if draftEvent != nil {
            draftEvent!.content.removeAll()
            for para in content {
                if para != "" {
                    draftEvent!.content.append(para)
                }
            }

            if registrationLink != "" {
                draftEvent!.registrationLink = registrationLink
            }

            if fb != "" {
                draftEvent!.facebook = fb
            }

            if insta != "" {
                draftEvent!.insta = "https://www.instagram.com/\(insta.replacingOccurrences(of: "@", with: ""))/"
            }

            if twit != "" {
                draftEvent!.twitter = twit
            }

            if web != "" {
                draftEvent!.website = web
            }

            if draftSubevents.count > 0 {
                draftEvent!.subevents = draftSubevents
            }
        }
    }

    func subeventSorter(this: Subevent, that: Subevent) -> Bool {
        return this.date <= that.date
    }

    func eventSorter(this: Event, that: Event) -> Bool {
        return this.date <= that.date
    }

    func filterEvents(filterBy: String) {
        if filterBy == "" {
            DispatchQueue.main.async {
                self.searchfilteredEvents = self.events
            }

        } else {
            DispatchQueue.main.async {
                self.searchfilteredEvents = self.events.filter { event in
                    event.title.lowercased().replacingOccurrences(of: " ", with: "").contains(filterBy.lowercased().replacingOccurrences(of: " ", with: "")) || event.subtitle.lowercased().replacingOccurrences(of: " ", with: "").contains(filterBy.lowercased().replacingOccurrences(of: " ", with: "")) || event.description.lowercased().replacingOccurrences(of: " ", with: "").contains(filterBy.lowercased().replacingOccurrences(of: " ", with: "")) || event.channels.lowercased().replacingOccurrences(of: " ", with: "").contains(filterBy.lowercased().replacingOccurrences(of: " ", with: ""))
                }
            }
        }
    }

    // MARK: - Channels

    @Published var channels = [String]()
    @Published var selectedChannels = [String]()
    func fetchChannels() {
        for announcement in announcements {
            if announcement.isApproved {
                for channel in announcement.channels {
                    if !channels.contains(channel) {
                        channels.append(channel)
                    }
                }
            }
        }

        if channels.contains("Everyone") {
            if !selectedChannels.contains("Everyone") {
                selectedChannels.append("Everyone")
                announcementFilter()
            }
        }

        channels.sort(by: channelSorter)
    }

    func channelSorter(this: String, that _: String) -> Bool {
        if selectedChannels.contains(this) {
            return true
        } else {
            return false
        }
    }

    // MARK: -

    // MARK: Misc Properties

    @Published var courses: [Course]?

    // MARK: Misc Functions

    func findMessage() -> String {
        let hour = Calendar.current.component(.hour, from: Date())

        switch hour {
        case 6 ..< 12: return "Morning"
        case 12: return "Noon"
        case 13 ..< 18: return "Afternoon"
        case 18 ..< 21: return "Evening"
        default: return "Night"
        }
    }

    func decodeCoursesJSON() {
        guard let jsonURL = Bundle.main.url(forResource: "Courses", withExtension: "json") else {
            print("Failed to find courses.json file in bundle")
            return
        }

        do {
            let jsonData = try Data(contentsOf: jsonURL)
            let decoder = JSONDecoder()
            var courses = try decoder.decode([Course].self, from: jsonData)

            // Convert links from string to URL
            for i in 0 ..< courses.count {
                let linkStrings = courses[i].links
                let linkURLs = linkStrings.compactMap { URL(string: $0) }
                courses[i].url = linkURLs
            }

            self.courses = courses
        } catch {
            print("Failed to decode courses.json: \(error.localizedDescription)")
        }
    }

    func colorToHex(_ color: Color) -> String {
        guard let components = UIColor(color).cgColor.components else {
            return "000000"
        }

        let red = Int(components[0] * 255)
        let green = Int(components[1] * 255)
        let blue = Int(components[2] * 255)

        return String(format: "%02X%02X%02X", red, green, blue)
    }

    func longDate(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "E, dd MMM yyyy HH:mm"
        return formatter.string(from: date)
    }

    func toBeHighlighted(_ text: String) -> String {
        let upto = text.firstIndex(of: "*")
        let sub = text.prefix(upTo: upto!)
        return String(sub)
    }

    func rest(_ text: String) -> String {
        let upto = text.firstIndex(of: "*")
        let sub = text.suffix(from: upto!)
        return String(sub.dropFirst(1))
    }

    // Define a function to store a button press log in local storage
    func storeButtonPressLog() {
        // Create a new button press log with the current date
        let buttonPressLog = ButtonPressLog(date: Date())

        // Load the existing button press logs from local storage, or create an empty array if there are none
        var buttonPressLogs: [ButtonPressLog] = []
        if let data = UserDefaults.standard.data(forKey: "ButtonPressLogs") {
            buttonPressLogs = try! JSONDecoder().decode([ButtonPressLog].self, from: data)
        }

        // Append the new button press log to the array
        buttonPressLogs.append(buttonPressLog)

        // Save the updated array of button press logs to local storage
        let data = try! JSONEncoder().encode(buttonPressLogs)
        UserDefaults.standard.set(data, forKey: "ButtonPressLogs")
    }

    // Define a function to check if a button press is allowed based on the existing button press logs
    func isButtonPressAllowed() -> Bool {
        // Load the existing button press logs from local storage, or create an empty array if there are none
        var buttonPressLogs: [ButtonPressLog] = []
        if let data = UserDefaults.standard.data(forKey: "ButtonPressLogs") {
            buttonPressLogs = try! JSONDecoder().decode([ButtonPressLog].self, from: data)
        }

        // Check if the most recent button press log occurred on the same day as today
        if let mostRecentButtonPressLog = buttonPressLogs.last,
           Calendar.current.isDate(mostRecentButtonPressLog.date, inSameDayAs: Date())
        {
            // A button press has already occurred today, so it is not allowed
            return false
        }

        // If we reach this point, a button press is allowed
        return true
    }
}

// Define a struct to represent the button press log
struct ButtonPressLog: Codable {
    let date: Date
}
