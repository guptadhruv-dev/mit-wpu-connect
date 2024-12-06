//  About_Tab.swift
//  MIT Connect

//  Created by Dhruv Gupta on 06/11/22.

import SwiftUI

struct About_Tab: View {
    @EnvironmentObject var viewModel: ViewModel
    @State var isCoursesShowing = false
    @State var isExecutivesShowing = false
    @State var isDirectionsShowing = false
    @State var isAdminShowing = false
    @State var isHistoryShowing = false
    let images = ["Executives - Thumbnail 1", "Executives - Thumbnail 2"]
    @State var activeImageIndex = 0
    @Environment(\.colorScheme) var colorScheme
    let imageSwitchTimer = Timer.publish(every: 3, on: .main, in: .common)
        .autoconnect()

    var body: some View {
        ScrollView(showsIndicators: false) {
            // MARK: -  Header

            VStack {
                Image("About Us - Header")
                    .resizable()
                    .scaledToFit()
                    .clipped()

                HStack {
                    Text("About")
                        .bold()
                    Text("MIT WPU")
                        .bold()
                }
                .padding(.horizontal)
                .font(Font.custom("Ubuntu-Light", size: 30))
                .padding(.vertical)
                .background(Color("Background"))
                .cornerRadius(10)
                .padding(.top, -35)
                .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
            }

            // MARK: - Content

            VStack(alignment: .center) {
                let size = UIScreen.main.bounds.width / 2

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 15) {
                        Button {
                            isHistoryShowing = true
                        } label: {
                            GeometryReader { geo in
                                Cards(imageName: "History", title: "History", height: Int(size), width: Int(size))
                                    .rotation3DEffect(Angle(degrees: (Double(geo.frame(in: .global).minX) * 2 - 130) / -25), axis: (x: 0, y: 1, z: 0))
                            }
                            .frame(width: size)
                        }

                        Button {
                            isDirectionsShowing = true
                        } label: {
                            GeometryReader { geo in
                                Cards(imageName: "Directions", title: "Directions", height: Int(size), width: Int(size))
                                    .rotation3DEffect(Angle(degrees: (Double(geo.frame(in: .global).minX * 2) - 130) / -25), axis: (x: 0, y: 1, z: 0))
                            }
                            .frame(width: size)
                        }

                        Button(action: {
                            isExecutivesShowing = true
                        }, label: {
                            GeometryReader { geo in
                                Cards(imageName: images[activeImageIndex], title: "Executives", height: Int(size), width: Int(size))
                                    .rotation3DEffect(Angle(degrees: (Double(geo.frame(in: .global).minX * 2) - 130) / -25), axis: (x: 0, y: 1, z: 0))
                            }
                            .frame(width: size)
                        })

                        Button {
                            isCoursesShowing = true
                        } label: {
                            GeometryReader { geo in
                                Cards(imageName: "Courses", title: "Courses", height: Int(size), width: Int(size))
                                    .rotation3DEffect(Angle(degrees: (Double(geo.frame(in: .global).minX * 2) - 130) / -25), axis: (x: 0, y: 1, z: 0))
                            }
                            .frame(width: size)
                        }

                        Link(destination: URL(string: "https://admissions.mitwpu.edu.in")!) {
                            GeometryReader { geo in
                                Cards(imageName: "Admissions", title: "Admissions", height: Int(size), width: Int(size))
                                    .rotation3DEffect(Angle(degrees: (Double(geo.frame(in: .global).minX * 2) - 130) / -25), axis: (x: 0, y: 1, z: 0))
                            }
                            .frame(width: size)
                            .padding(.trailing, size / 2.5)
                        }
                    }
                    .frame(height: size + 100)
                    .animation(.easeInOut(duration: 0.8), value: 0)
                }
            }
        }
        .foregroundColor(Color("Font"))
        .ignoresSafeArea(.all, edges: [.top, .bottom])
        .background(Color("Background"))
        .fullScreenCover(isPresented: $isCoursesShowing) {
            Courses(isCoursesShowing: $isCoursesShowing)
        }
        .fullScreenCover(isPresented: $isExecutivesShowing) {
            Executives_Page(isExecutivesShowing: $isExecutivesShowing)
        }
        .fullScreenCover(isPresented: $isDirectionsShowing) {
            CampusDirections(isShowing: $isDirectionsShowing)
                .ignoresSafeArea()
        }
        .fullScreenCover(isPresented: $isHistoryShowing) {
            History(isHistoryShowing: $isHistoryShowing)
        }
    }
}

struct About_Tab_Previews: PreviewProvider {
    static var previews: some View {
        About_Tab()
    }
}
