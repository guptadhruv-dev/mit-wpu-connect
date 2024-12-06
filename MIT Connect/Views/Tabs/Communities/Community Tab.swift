//  Community_Tab.swift
//  MIT Connect

//  Created by Dhruv Gupta on 23/10/22.

import SwiftUI

struct Community_Tab: View {
    @EnvironmentObject var viewModel: ViewModel
    @State var animationControl = 20.0
    @State var isDetailedViewAppearing = false
    @Environment(\.safeAreaInsets) private var safeAreaInsets
    @State var searchText = ""
    @State var isCommunityRegShowing = false

    var body: some View {
        ScrollView(showsIndicators: false) {
            // MARK: - Header

            VStack {
                Text("Communities")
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

            VStack(spacing: 0) {
                HStack {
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
                                    .frame(width: 20, height: 20)
                                    .foregroundColor(Color("Font"))
                            }
                        }
                        .padding(.trailing, 12)
                    }
                    .foregroundColor(.black)
                    .frame(height: 46)
                    .onChange(of: searchText) { _ in
                        viewModel.filterCommunities(filterBy: searchText)
                    }
                    .animation(.easeInOut, value: 0.5)

                    Spacer()
                    Button {
                        isCommunityRegShowing = true
                    } label: {
                        ZStack(alignment: .center) {
                            Circle()
                                .scaledToFit()
                                .foregroundColor(Color("Overlay"))
                                .frame(width: 49, height: 49)
                                .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
                            Image(systemName: "person.crop.circle.fill.badge.plus")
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

                if !viewModel.searchfilteredCommunities.isEmpty {
                    VStack {
                        ForEach(viewModel.searchfilteredCommunities, id: \.id) { community in

                            if community.isApproved {
                                Button {
                                    viewModel.selectedCommunity = community
                                    if viewModel.selectedCommunity != nil && viewModel.selectedCommunity == community {
                                        isDetailedViewAppearing = true
                                    }
                                } label: {
                                    Community_Card(community: community, primary: viewModel.hexToColor(community.theme?[0] ?? ""), secondary: viewModel.hexToColor(community.theme?[1] ?? ""))
                                        .padding(.horizontal, 17)
                                        .padding(.bottom, 25)
                                }
                            }
                        }
                    }
                    .padding(.bottom, 150)
                } else {
                    ZStack {
                        VStack(alignment: .leading, spacing: 25) {
                            ForEach(0 ... 5, id: \.self) { _ in

                                VStack(spacing: 20) {
                                    ShimmerEffectBox()
                                        .frame(height: 50)
                                        .cornerRadius(10)

                                    ShimmerEffectBox()
                                        .frame(height: 150)
                                        .cornerRadius(10)
                                }
                                .padding()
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
        .ignoresSafeArea(.keyboard, edges: .bottom)
        .background(Color("Background"))
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation(.easeInOut(duration: 0.8)) {
                    animationControl = 280
                }
            }
        }
        .fullScreenCover(isPresented: $isDetailedViewAppearing) {
            Community_Detailed(isDetailedViewAppearing: $isDetailedViewAppearing, primary: viewModel.hexToColor(viewModel.selectedCommunity!.theme?[0] ?? ""), secondary: viewModel.hexToColor(viewModel.selectedCommunity!.theme?[1] ?? ""))
        }
        .fullScreenCover(isPresented: $isCommunityRegShowing) {
            if viewModel.userIsLoggedIn {
                Community_Registration_Form(isCommunityRegShowing: $isCommunityRegShowing)
            } else {
                LoginView(isLoginFormShowing: $isCommunityRegShowing)
            }
        }
    }
}

struct Community_Tab_Previews: PreviewProvider {
    static var previews: some View {
        Community_Tab()
    }
}
