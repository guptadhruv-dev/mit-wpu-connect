//  Root TabView.swift
//  MIT Connect

//  Created by Dhruv Gupta on 17/09/22.

import FirebaseFirestore
import StoreKit
import SwiftUI

struct Root_TabView: View {
    @EnvironmentObject var viewModel: ViewModel
    @State var isSheetShowing = true
    @State var showUpdateAlert = false

    // MARK: - Properties
    @State var userSelectedTab = "announcements"
    @State var xAxis: CGFloat = UIScreen.screenWidth / 2.0 - 15
    @Namespace var animation
    var tabs = ["info", "communities", "announcements", "calender", "settings"]

    /// Removing the default tab bar as soon as the root view loads
    init() {
        UITabBar.appearance().isHidden = true
    }

    // MARK: - View Definition

    var body: some View {
        ZStack(alignment: Alignment(horizontal: .center, vertical: .bottom)) {
            // MARK: Tab Content

            TabView(selection: $userSelectedTab) {
                About_Tab()
                    .ignoresSafeArea(.all, edges: .all)
                    .tag("info")

                Community_Tab()
                    .ignoresSafeArea(.all, edges: .all)
                    .tag("communities")

                Announcements_Tab()
                    .ignoresSafeArea(.all, edges: .all)
                    .tag("announcements")

                Event_Tab()
                    .ignoresSafeArea(.all, edges: .all)
                    .tag("calender")

                Settings()
                    .ignoresSafeArea(.all, edges: .all)
                    .tag("settings")
            }

            // MARK: Tab Bar

            HStack(spacing: 0) {
                ForEach(tabs, id: \.self) { tab in
                    GeometryReader { reader in
                        Button {
                            withAnimation(.spring()) {
                                userSelectedTab = tab
                                xAxis = reader.frame(in: .global).minX
                            }
                        } label: {
                            Image(tab)
                                .resizable()
                                .renderingMode(.template)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 29, height: 29)
                                .foregroundColor(Color("Background"))
                                .padding(userSelectedTab == tab ? 14 : 0)
                                .background(Color("Navigation Bar").opacity(userSelectedTab == tab ? 1 : 0).clipShape(Circle()))
                                .matchedGeometryEffect(id: tab, in: animation)
                                .offset(x: userSelectedTab == tab ? (reader.frame(in: .global).minX - reader.frame(in: .global).midX + 3) : 0, y: userSelectedTab == tab ? -65 : 0)
                        }
                    }
                    .frame(width: 35, height: 40)
                    if tab != tabs.last {
                        Spacer(minLength: 0)
                    }
                }
            }
            .padding(.horizontal, 30)
            .padding(.vertical, 13)
            .padding(.top, 10)
            .background(Color("Navigation Bar").clipShape(CustomShape(xAxis: xAxis)).cornerRadius(35))
            .padding()
        }
        .smoothAnimation()
        .background(Color("Background"))
        .fullScreenCover(isPresented: $isSheetShowing) {
            SplashScreen(splashScreen: $isSheetShowing)
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
        .toast(isPresenting: $showUpdateAlert) {
            AlertToast(type: .systemImage("exclamationmark.triangle.fill", Color.yellow), title: "Update Available")
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                checkForUpdateUsingBundleID(bundleID: "tech.rkit.MIT-Connect") { response in
                    DispatchQueue.main.async {
                        self.showUpdateAlert = response
                    }
                }
            }
        }
    }

    func checkForUpdateUsingBundleID(bundleID: String, completion: @escaping (Bool) -> Void) {
        guard let url = URL(string: "https://itunes.apple.com/lookup?bundleId=\(bundleID)") else {
            completion(false)
            return
        }

        let task = URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data else {
                completion(false)
                return
            }

            do {
                let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
                guard let results = json?["results"] as? [[String: Any]], let latestVersion = results.first?["version"] as? String else {
                    completion(false)
                    return
                }

                // Get the app's current version number from the local bundle
                guard let localVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String else {
                    completion(false)
                    return
                }

                // Compare the two versions to check for an update
                let shouldUpdate = latestVersion.compare(localVersion, options: .numeric) == .orderedDescending
                if shouldUpdate {
                    completion(true)
                } else {
                    completion(false)
                }
            } catch {
                completion(false)
            }
        }
        task.resume()
    }
}

struct Root_TabView_Previews: PreviewProvider {
    static var previews: some View {
        Root_TabView()
    }
}

// For Custom TabBar
struct CustomShape: Shape {
    var xAxis: CGFloat

    var animatableData: CGFloat {
        get { return xAxis }
        set { xAxis = newValue }
    }

    func path(in rect: CGRect) -> Path {
        return Path { path in

            path.move(to: CGPoint(x: 0, y: 0))
            path.addLine(to: CGPoint(x: rect.width, y: 0))
            path.addLine(to: CGPoint(x: rect.width, y: rect.height))
            path.addLine(to: CGPoint(x: 0, y: rect.height))

            let center = xAxis
            path.move(to: CGPoint(x: center - 70, y: 0))
            let to1 = CGPoint(x: center, y: 35)
            let control1 = CGPoint(x: center - 35, y: 0)
            let control2 = CGPoint(x: center - 35, y: 35)

            let to2 = CGPoint(x: center + 70, y: 0)
            let control3 = CGPoint(x: center + 35, y: 35)
            let control4 = CGPoint(x: center + 35, y: 0)

            path.addCurve(to: to1, control1: control1, control2: control2)
            path.addCurve(to: to2, control1: control3, control2: control4)
        }
    }
}

struct BackgroundColorStyle: ViewModifier {
    func body(content: Content) -> some View {
        return content
            .background(Color("Background"))
    }
}

extension UIScreen {
    static let screenWidth = UIScreen.main.bounds.size.width
    static let screenHeight = UIScreen.main.bounds.size.height
    static let screenSize = UIScreen.main.bounds.size
}

struct SmoothAnimationModifier: ViewModifier {
    func body(content: Content) -> some View {
        content.animation(.easeInOut)
    }
}

extension View {
    func smoothAnimation() -> some View {
        modifier(SmoothAnimationModifier())
    }
}
