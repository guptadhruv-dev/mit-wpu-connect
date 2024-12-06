//  Models and Extensions.swift
//  MIT Connect

//  Created by Dhruv Gupta on 23/09/22.

import CoreLocation
import FirebaseFirestore
import FirebaseFirestoreSwift
import Foundation
import UIKit

// MARK: - Announcement Model

struct Announcement: Codable, Identifiable, Hashable {
    @DocumentID var id: String?
    var image: String?, title: String, subtitle: String, content: [String]
    var link: String?, buttonText: String?, date: Date, channels: [String], priority: Int?, isApproved: Bool
}

// MARK: - Community Model

struct Community: Codable, Identifiable, Hashable {
    @DocumentID var id: String?
    var isApproved: Bool

    // Fundamental
    var shortDesc: String, name: String, caption: String, coverImage: String, phone: [String], email: [String],
        logo: [String], description: [String], priority: Int?, theme: [String]?

    // Miscellaneous
    var recruitmentLink: String?, recruitmentContent: String?, recruitmentButtonText: String?
    var website: String?, insta: String?, twitter: String?, facebook: String?, discord: String?, linkedin: String?
    var achievements: [Achievement]?
    var executives: [Executive]?
}

struct Achievement: Codable, Hashable {
    var image: String?, description: String
}

struct Executive: Codable, Hashable {
    var image: String?, name: String, designation: String, priority: Int?
}

// MARK: - Location Model

struct Location: Identifiable, Codable {
    @DocumentID var id: String?
    var locationName: String
    var locationImageURL: String
    var locationDesc: String
    var locationDetailedDesc: String
    var locationCoo: GeoPoint?
    var locationLat: CLLocationDegrees?
    var locationLong: CLLocationDegrees?
    var locationKeywords: String?
}

// MARK: - Event Model

struct Event: Identifiable, Codable {
    @DocumentID var id: String?
    var title: String, subtitle: String, date: Date, channels: String, location: String?, content: [String], image: String, registrationLink: String?, description: String, subevents: [Subevent]?, website: String?, insta: String?, twitter: String?, facebook: String?, theme: [String]?
    var isApproved: Bool
}

struct Subevent: Identifiable, Codable {
    @DocumentID var id: String?
    var title: String, image: String?, subtitle: String, date: Date, registrationLink: String?
}

// MARK: - Courses Model

struct Course: Identifiable, Hashable, Decodable {
    var id: String, name: String, schools: [String], links: [String], url: [URL]?
}

struct iOS: Decodable {
    var supported_ios_versions = [String]()
}

// MARK: - Text Helpers

extension String {
    func capitalizingFirstLetter() -> String {
        return prefix(1).uppercased() + lowercased().dropFirst()
    }

    mutating func capitalizeFirstLetter() {
        self = capitalizingFirstLetter()
    }
}
