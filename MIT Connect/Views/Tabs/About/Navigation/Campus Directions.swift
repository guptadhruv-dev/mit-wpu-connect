//  CampusDirections.swift
//  MIT Connect

//  Created by Dhruv Gupta on 08/11/22.

import SwiftUI
import WebKit

struct CampusDirections: View {
    @EnvironmentObject var model: ViewModel
    @State var showMapView = false
    @State var selectedLoc: Location?
    @State var isBrowserShowing: Bool = false
    @Binding var isShowing: Bool
    @State private var searchText = ""
    @State private var isEditing = false

    var body: some View {
        NavigationView {
            if !showMapView {
                ZStack {
                    VStack {
                        HStack {
                            Button {
                                withAnimation(.easeInOut) {
                                    isShowing = false
                                }
                            } label: {
                                Image(systemName: "chevron.backward.circle.fill")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 28)
                            }

                            Spacer()

                            HStack(alignment: .center, spacing: 0) {
                                Text("@")
                                    .bold()
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)
                                Text("the")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)
                                Text("world")
                                    .bold()
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)
                                Text("peace")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)
                                Text("uni")
                                    .bold()
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)
                            }
                            .font(Font.custom("Ubuntu-Light", size: 28))
                            .foregroundColor(Color("Navigation Bar"))

                            Spacer()

                            Button {
                                DispatchQueue.main.async {
                                    showMapView = true
                                }

                            } label: {
                                Image(systemName: "map.circle.fill")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 28)
                            }
                        }
                        .padding(.top, 60)
                        .padding(.horizontal, 17)

                        Rectangle()
                            .frame(height: 1)
                            .padding(.horizontal, 17)

                        ScrollView {
                            VStack {
                                ZStack(alignment: .leading) {
                                    Rectangle()
                                        .foregroundColor(Color("Overlay"))
                                        .cornerRadius(10)
                                        .padding(2)
                                    HStack {
                                        TextField("Heading somewhere?", text: $searchText)
                                            .font(Font.custom("Ubuntu-Regular", size: 19))
                                            .padding()
                                            .scaledToFill()
                                            .foregroundColor(Color("Font"))

                                        Spacer()
                                        Button {
                                            searchText = ""
                                        } label: {
                                            Image(systemName: "xmark.circle.fill")
                                                .resizable()
                                                .frame(width: 20, height: 20)
                                                .foregroundColor(Color("Font"))
                                                .opacity(0.7)
                                        }
                                    }
                                    .padding(.trailing, 15)
                                }
                                .foregroundColor(.black)
                                .frame(height: 46)
                                .padding(.horizontal, 17)
                                .padding(.vertical, 14)
                                .onChange(of: searchText) { _ in

                                    model.filterLocs(filterBy: searchText)
                                }
                                .animation(.easeInOut, value: 0.5)

                                ForEach(model.searchfilteredLocations) { loc in

                                    Button {
                                        withAnimation(.easeInOut(duration: 0.8)) {
                                            selectedLoc = loc
                                            showMapView = true
                                        }

                                    } label: {
                                        CampusDirectionListItem(loc: loc)
                                            .padding(.bottom, 10)
                                    }
                                }
                            }
                            .padding(.bottom, 50)
                            .padding(.top, 5)
                        }
                    }
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()

                            Button {
                                isBrowserShowing = true
                            } label: {
                                HStack {
                                    Text("Switch to 360 Virtual Tour")

                                    Image(systemName: "location.fill.viewfinder")
                                }
                                .foregroundColor(Color("Secondary"))
                                .font(Font.custom("Ubuntu-Bold", size: 13))
                                .padding()
                                .background(Rectangle()
                                    .foregroundColor(Color("Font"))
                                    .cornerRadius(10).shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4))
                                .padding(.top, 5)
                            }
                        }
                        .padding(.bottom, 50)
                        .padding(.trailing)
                    }
                }
                .smoothAnimation()
                .foregroundColor(Color("Font"))
                .ignoresSafeArea()
                .background(Color("Background"))
                .navigationBarHidden(true)
                .sheet(isPresented: $isBrowserShowing) {
                    ZStack {
                        SwiftUIWebView(url: "https://www.iviewd.com/mit_pune/")
                        VStack {
                            HStack {
                                Button {
                                    isBrowserShowing = false
                                } label: {
                                    Image(systemName: "chevron.backward.circle.fill")
                                        .resizable()
                                        .foregroundColor(Color("Background"))
                                        .frame(width: 35, height: 35)
                                        .padding()
                                }

                                Spacer()
                            }
                            .padding()
                            Spacer()
                        }
                    }
                }
            } else {
                ZStack(alignment: .top) {
                    MapView(selectedLocation: $selectedLoc)
                        .smoothAnimation()
                        .ignoresSafeArea()
                        .sheet(item: $selectedLoc) { loc in
                            DetailView(loc: loc)
                                .ignoresSafeArea()
                        }
                    HStack {
                        Button {
                            isShowing = false
                        } label: {
                            Image(systemName: "chevron.backward.circle.fill")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 30)
                                .foregroundColor(Color("Font"))
                        }

                        Spacer()

                        HStack(alignment: .center, spacing: 0) {
                            Text("@")
                                .bold()
                                .lineLimit(1)
                                .minimumScaleFactor(0.5)
                            Text("the")
                                .lineLimit(1)
                                .minimumScaleFactor(0.5)
                            Text("world")
                                .bold()
                                .lineLimit(1)
                                .minimumScaleFactor(0.5)
                            Text("peace")
                                .lineLimit(1)
                                .minimumScaleFactor(0.5)
                            Text("uni")
                                .bold()
                                .lineLimit(1)
                                .minimumScaleFactor(0.5)
                        }
                        .font(Font.custom("Ubuntu-Light", size: 28))
                        .foregroundColor(Color("Navigation Bar"))

                        Spacer()

                        Button {
                            withAnimation(.easeInOut(duration: 0.8)) {
                                showMapView = false
                            }

                        } label: {
                            Image(systemName: "list.bullet.circle.fill")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 30)
                                .foregroundColor(Color("Font"))
                        }
                    }
                    .padding(.bottom)
                    .padding(.horizontal, 17)
                    .background(Color("Background"))
                }
                .smoothAnimation()
                .navigationBarHidden(true)
            }
        }
    }
}

struct SwiftUIWebView: UIViewRepresentable {
    typealias UIViewType = WKWebView
    let url: String
    let webView: WKWebView

    init(url: String) {
        self.url = url
        webView = WKWebView(frame: .zero)
        webView.load(URLRequest(url: URL(string: url)!))
    }

    func makeUIView(context _: Context) -> WKWebView {
        webView
    }

    func updateUIView(_: WKWebView, context _: Context) {}
}
