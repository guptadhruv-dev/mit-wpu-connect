//  Community_Detailed.swift
//  MIT Connect

//  Created by Dhruv Gupta on 30/10/22.

import SwiftUI

struct Community_Detailed: View {
    @EnvironmentObject var viewModel: ViewModel
    @State var selectedTab: Int = 0
    @Binding var isDetailedViewAppearing: Bool
    let primary: Color?
    let secondary: Color?

    var body: some View {
        let c = viewModel.selectedCommunity!

        ScrollView(showsIndicators: false) {
            ZStack(alignment: .topLeading) {
                AsyncImage(url: URL(string: c.coverImage)) { phase in
                    switch phase {
                    case let .success(image):
                        // Show the loaded image.
                        image
                            .resizable()
                            .scaledToFit()
                    default:
                        Image("Placeholder")
                            .resizable()
                            .scaledToFit()
                    }
                }
                .smoothAnimation()

                Button {
                    isDetailedViewAppearing = false
                } label: {
                    ZStack {
                        Circle()
                            .frame(width: 37)
                        Image(systemName: "chevron.backward.circle.fill")
                            .resizable()
                            .foregroundColor(secondary == nil ? Color("Overlay") : secondary)
                            .frame(width: 35, height: 35)
                    }
                    .padding(.top, 60)
                    .padding(.leading, 30)
                }
            }

            HStack(alignment: .top) {
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedTab = 0
                    }
                } label: {
                    VStack(spacing: 10) {
                        Text("Home")
                            .font(selectedTab == 0 ? Font.custom("Ubuntu-Bold", size: 16) : Font.custom("Ubuntu-Regular", size: 16))

                        if selectedTab == 0 {
                            Rectangle()
                                .frame(height: 1)
                        }
                    }
                    .fixedSize()
                }

                Spacer()
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedTab = 1
                    }
                } label: {
                    VStack(spacing: 10) {
                        Text("Achievements")
                            .font(selectedTab == 1 ? Font.custom("Ubuntu-Bold", size: 16) : Font.custom("Ubuntu-Regular", size: 16))
                        if selectedTab == 1 {
                            Rectangle()
                                .frame(height: 1)
                        }
                    }
                    .fixedSize()
                }

                Spacer()
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedTab = 2
                    }
                } label: {
                    VStack(spacing: 10) {
                        Text("Contact")
                            .font(selectedTab == 2 ? Font.custom("Ubuntu-Bold", size: 16) : Font.custom("Ubuntu-Regular", size: 16))
                        if selectedTab == 2 {
                            Rectangle()
                                .frame(height: 1)
                        }
                    }
                    .fixedSize()
                }
            }
            .padding(.top, 8)
            .padding(.horizontal, 17)

            if selectedTab == 0 {
                CD_Home(primary: primary, secondary: secondary)
            } else if selectedTab == 1 {
                CD_Achievements(primary: primary, secondary: secondary)
            } else if selectedTab == 2 {
                CD_Contact(primary: primary, secondary: secondary)
            } else {
                ZStack {
                    Rectangle()
                        .foregroundColor(Color("Overlay"))
                    ProgressView()
                        .tint(Color("Font"))
                }.ignoresSafeArea()
            }
        }
        .smoothAnimation()
        .foregroundColor(primary == nil ? Color("Font") : primary)
        .background(secondary == nil ? Color("Overlay") : secondary)
        .ignoresSafeArea()
    }
}
