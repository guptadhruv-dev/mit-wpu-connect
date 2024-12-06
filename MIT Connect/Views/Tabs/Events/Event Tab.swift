//  Event_Tab.swift
//  MIT Connect

//  Created by Dhruv Gupta on 27/10/22.

import SwiftUI

struct Event_Tab: View {
    @EnvironmentObject var viewModel: ViewModel
    @State var animationControl = 20.0
    @State var searchText = ""
    @Environment(\.safeAreaInsets) private var safeAreaInsets
    @State var isToastPresenting = false
    @State var isDetailedViewPresenting = false
    @State var isEventRegPresenting = false

    var body: some View {
        VStack(spacing: 0) {
            ScrollView(showsIndicators: false) {
                // Tab Header
                VStack {
                    Text("Events")
                        .font(Font.custom("Aboreto-Regular", size: 40))
                        .padding(.bottom, -5)
                    Rectangle()
                        .frame(width: animationControl, height: 1)

                    HStack(spacing: 0) {
                        Text("Under ")
                            .font(Font.custom("Ubuntu-Light", size: 20))
                        Text("MIT ")
                            .font(Font.custom("Ubuntu-Bold", size: 20))
                        Text("WPU")
                            .font(Font.custom("Ubuntu-Bold", size: 20))
                    }
                }
                .padding(.top, safeAreaInsets.top + 20)
                .padding(.bottom, 21)

                // Search
                HStack(spacing: 0) {
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .foregroundColor(Color("Overlay"))
                            .cornerRadius(10)
                            .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
                            .padding(2)
                        HStack {
                            TextField("What are you looking for?", text: $searchText)
                                .font(Font.custom("Ubuntu-Regular", size: 16))
                                .padding(.vertical)
                                .padding(.leading, 12)
                                .scaledToFill()
                                .foregroundColor(Color("Font"))
                                .ignoresSafeArea(.keyboard)

                            Spacer()
                            Button {
                                searchText = ""
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 20, height: 20)
                                    .foregroundColor(Color("Font"))
                            }
                        }
                        .padding(.trailing, 12)
                    }
                    .foregroundColor(.black)
                    .frame(height: 46)
                    .onChange(of: searchText) { _ in
                        viewModel.filterEvents(filterBy: searchText)
                    }
                    .animation(.easeInOut, value: 0.5)

                    Spacer()
                    Button {
                        withAnimation(.easeInOut(duration: 0.8)) {
                            isEventRegPresenting = true
                        }
                    } label: {
                        ZStack(alignment: .center) {
                            Circle()
                                .scaledToFit()
                                .foregroundColor(Color("Overlay"))
                                .frame(width: 49, height: 49)
                                .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
                            Image(systemName: "calendar.badge.plus")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 24, height: 24)
                                .foregroundColor(Color("Navigation Bar"))
                        }
                    }
                    Spacer()
                }
                .padding(.horizontal, 17)
                .padding(.bottom, 30)

                .onChange(of: searchText) { _ in
                    viewModel.filterEvents(filterBy: searchText)
                }
                .animation(.easeInOut, value: 0.5)

                if !viewModel.searchfilteredEvents.isEmpty {
                    VStack {
                        ForEach(viewModel.searchfilteredEvents) { event in
                            if event.isApproved {
                                Button {
                                    viewModel.selectedEvent = event
                                    isDetailedViewPresenting = true
                                } label: {
                                    if event.theme != nil {
                                        Event_Card(event: event, isToastPresenting: $isToastPresenting, primary: viewModel.hexToColor(event.theme![0]), secondary: viewModel.hexToColor(event.theme![1]))
                                            .padding(.horizontal, 17)
                                            .padding(.bottom, 30)
                                    } else {
                                        Event_Card(event: event, isToastPresenting: $isToastPresenting, primary: nil, secondary: nil)
                                            .padding(.horizontal, 17)
                                            .padding(.bottom, 30)
                                    }
                                }
                            }
                        }
                    }.padding(.bottom, 150)
                } else {
                    ZStack {
                        VStack(alignment: .leading, spacing: 20) {
                            ForEach(0 ... 5, id: \.self) { _ in

                                VStack(spacing: 17) {
                                    ShimmerEffectBox()
                                        .frame(height: 100)
                                        .cornerRadius(10)

                                    ShimmerEffectBox()
                                        .frame(height: 200)
                                        .cornerRadius(10)
                                }
                                .padding(17)
                                .background(Color("Navigation Bar").opacity(0.1))
                                .cornerRadius(10)
                            }
                            Spacer()
                        }
                        .padding(.horizontal, 17)
                    }
                    .ignoresSafeArea()
                    .background(
                        Color("Background"))
                }
            }
        }
        .foregroundColor(Color("Font"))
        .background(Color("Background"))
        .fullScreenCover(isPresented: $isDetailedViewPresenting, content: {
            if viewModel.selectedEvent!.theme != nil {
                Event_Detailed(isDetailedViewShowing: $isDetailedViewPresenting, primary: viewModel.hexToColor(viewModel.selectedEvent!.theme![0]), secondary: viewModel.hexToColor(viewModel.selectedEvent!.theme![1]))
            } else {
                Event_Detailed(isDetailedViewShowing: $isDetailedViewPresenting, primary: nil, secondary: nil)
            }
        })

        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation(.easeInOut(duration: 0.8)) {
                    animationControl = 145
                }
            }
        }
        .toast(isPresenting: $isToastPresenting) {
            AlertToast(displayMode: .hud, type: .complete(Color("Overlay")), title: "You'll be Notified", style: .style(backgroundColor: Color("Navigation Bar"), titleColor: Color("Overlay"), titleFont: Font.custom("Ubuntu-Bold", size: 14)))
        }
        .fullScreenCover(isPresented: $isEventRegPresenting) {
            if viewModel.userIsLoggedIn {
                Event_Registration_Form(isEventRegShowing: $isEventRegPresenting)
            } else {
                LoginView(isLoginFormShowing: $isEventRegPresenting)
            }
        }
    }
}

extension UIApplication {
    var keyWindow: UIWindow? {
        connectedScenes
            .compactMap {
                $0 as? UIWindowScene
            }
            .flatMap {
                $0.windows
            }
            .first {
                $0.isKeyWindow
            }
    }
}

private struct SafeAreaInsetsKey: EnvironmentKey {
    static var defaultValue: EdgeInsets {
        UIApplication.shared.keyWindow?.safeAreaInsets.swiftUiInsets ?? EdgeInsets()
    }
}

extension EnvironmentValues {
    var safeAreaInsets: EdgeInsets {
        self[SafeAreaInsetsKey.self]
    }
}

private extension UIEdgeInsets {
    var swiftUiInsets: EdgeInsets {
        EdgeInsets(top: top, leading: left, bottom: bottom, trailing: right)
    }
}
