//  MIT_ConnectApp.swift
//  MIT Connect

//  Created by Dhruv Gupta on 15/09/22.

import FirebaseCore
import SwiftUI

@main
struct MIT_ConnectApp: App {
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            Root_TabView()
                .environmentObject(ViewModel())
        }
    }
}
