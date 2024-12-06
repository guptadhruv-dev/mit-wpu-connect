//  Announcement Sheet.swift
//  MIT Connect

//  Created by Dhruv Gupta on 27/09/22.

import SwiftUI

struct Announcement_Sheet: View {
    @EnvironmentObject var model: ViewModel

    var body: some View {
        if model.selectedAnnouncement != nil {
            ScrollView(showsIndicators: false) {
                if let url = URL(string: model.selectedAnnouncement!.image ?? "") {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case let .success(image):
                            // Show the loaded image.
                            image
                                .resizable()
                                .scaledToFit()
                                .padding(.bottom, 17)
                        default:
                            Image("Placeholder")
                                .resizable()
                                .scaledToFit()
                                .padding(.bottom, 17)
                        }
                    }
                    .smoothAnimation()
                }

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(model.selectedAnnouncement!.channels, id: \.self) { channel in
                            Text(channel)
                                .padding(8)
                                .background(Color("Font"))
                                .cornerRadius(5)
                        }
                    }
                }
                .foregroundColor(Color("Overlay"))
                .font(Font.custom("Ubuntu-Bold", size: 14))
                .padding(.horizontal, 17)
                .padding(.top, model.selectedAnnouncement!.image == nil ? 17 : 0)

                VStack(alignment: .leading, spacing: 2) {
                    HStack { Spacer() }
                    Text(model.longDate(date: model.selectedAnnouncement!.date))
                        .padding(.bottom, -2)
                    Text(model.selectedAnnouncement!.title)
                        .font(Font.custom("Ubuntu-Bold", size: 30))
                    Text(model.selectedAnnouncement!.subtitle)
                }
                .padding(.horizontal, 17)
                .padding(.top, 10)

                Rectangle()
                    .frame(height: 1)
                    .padding(.vertical, 10)
                    .padding(.horizontal, 18)

                VStack(alignment: .leading, spacing: 10) {
                    ForEach(model.selectedAnnouncement!.content, id: \.self) { text in
                        Text(text)
                    }
                    HStack { Spacer() }
                }
                .padding(.horizontal, 17)
                .padding(.bottom, model.selectedAnnouncement!.link != nil ? 0 : 200)

                if model.selectedAnnouncement!.link != nil {
                    Link(destination: URL(string: model.selectedAnnouncement!.link!)!) {
                        let text = model.selectedAnnouncement!.buttonText

                        HStack {
                            Spacer()
                            Text(text != nil ? text! : "Register Now")
                                .font(Font.custom("Ubuntu-Bold", size: 16))
                                .foregroundColor(Color("Background"))
                                .padding()
                            Spacer()
                        }
                        .background(Color("Font"))
                        .cornerRadius(10)
                        .padding(.horizontal, 17)
                        .padding(.bottom, 50)
                    }
                }
            }
            .smoothAnimation()
            .foregroundColor(Color("Font"))
            .ignoresSafeArea()
            .font(Font.custom("Ubuntu-Light", size: 14))
            .background(Color("Overlay"))

        } else {
            ZStack {
                Rectangle()
                    .foregroundColor(Color("Overlay"))
                ProgressView()
                    .tint(Color("Font"))
            }.ignoresSafeArea()
        }
    }
}

struct Announcement_Sheet_Previews: PreviewProvider {
    static var previews: some View {
        Announcement_Sheet()
            .environmentObject(ViewModel())
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}
