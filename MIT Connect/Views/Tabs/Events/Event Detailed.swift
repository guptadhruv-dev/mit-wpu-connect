//  Event Detailed.swift
//  MIT Connect

//  Created by Dhruv Gupta on 17/02/23.

import SwiftUI

struct Event_Detailed: View {
    @EnvironmentObject var model: ViewModel
    @Binding var isDetailedViewShowing: Bool
    @State var readMoreActivated = false
    let primary: Color?
    let secondary: Color?

    var body: some View {
        if let e = model.selectedEvent {
            ScrollView(showsIndicators: false) {
                ZStack(alignment: .topLeading) {
                    AsyncImage(url: URL(string: e.image)) { phase in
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
                        isDetailedViewShowing = false
                    } label: {
                        ZStack {
                            Circle()
                                .frame(width: 37)
                            Image(systemName: "chevron.backward.circle.fill")
                                .resizable()
                                .foregroundColor(secondary == nil ? Color("Background") : secondary)
                                .frame(width: 35, height: 35)
                        }
                        .padding(.top, 60)
                        .padding(.leading, 30)
                    }
                }
                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: 3) {
                        HStack { Spacer() }
                        Text(e.title)
                            .font(Font.custom("Ubuntu-Bold", size: 26))
                            .multilineTextAlignment(.leading)
                        Text(e.subtitle)
                            .multilineTextAlignment(.leading)
                    }
                    .padding(.top, 17)

                    Rectangle()
                        .frame(height: 1)
                        .padding(.vertical, 17)

                    VStack(alignment: .leading, spacing: 4) {
                        HStack(alignment: .center, spacing: 0) {
                            HStack(alignment: .center, spacing: 6) {
                                Image(systemName: "calendar")
                                    .resizable()
                                    .frame(width: 14, height: 14)

                                Text(e.date.formatted(date: .complete, time: .omitted))
                                    .lineLimit(1)
                            }
                            Spacer()
                            HStack(alignment: .center, spacing: 6) {
                                Text(e.date.formatted(date: .omitted, time: .shortened))
                                    .lineLimit(1)

                                Image(systemName: "clock.fill")
                                    .resizable()
                                    .frame(width: 14, height: 14)
                            }
                        }
                        HStack(alignment: .center, spacing: 6) {
                            Image(systemName: "person.2.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 16, height: 16)

                            Text(e.channels)
                                .lineLimit(1)
                        }

                        if e.location != nil {
                            HStack(alignment: .center, spacing: 6) {
                                Image(systemName: "mappin.circle.fill")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 14, height: 14)

                                Text(e.location!)
                                    .lineLimit(1)
                            }
                        }
                    }
                    .padding(.bottom, 17)

                    FramedTitle(title: "Description", image: "doc.plaintext.fill", primary: primary, secondary: secondary)
                    VStack(alignment: .leading, spacing: 17) {
                        ForEach(0 ..< e.content.count, id: \.self) { index in
                            if index == 0 || readMoreActivated {
                                Text(e.content[index])
                                    .multilineTextAlignment(.leading)
                            }
                        }

                        HStack {
                            Button {
                                withAnimation(.easeIn(duration: 0.8)) {
                                    if !readMoreActivated {
                                        readMoreActivated = true
                                    } else {
                                        readMoreActivated = false
                                    }
                                }

                            } label: {
                                HStack {
                                    Text(readMoreActivated ? "Read Less" : "Read More")
                                        .font(Font.custom("Ubuntu-LightItalic", size: 14))
                                        .foregroundColor(primary == nil ? Color("Navigation Bar") : primary)
                                        .fixedSize()
                                    Spacer()
                                }
                            }
                            Spacer()
                        }
                    }
                    .padding(.top, 17)
                    .padding(.bottom, 17)

                    Group {
                        if e.subevents != nil {
                            FramedTitle(title: "Sub Events", image: "circle.hexagonpath.fill", primary: primary, secondary: secondary)
                            VStack(alignment: .leading, spacing: 17) {
                                ForEach(0 ..< e.subevents!.count, id: \.self) { index in
                                    Subevent_Card(s: e.subevents![index], primary: primary, secondary: secondary)
                                }
                            }
                            .padding(.vertical, 17)
                        }

                        if e.insta != nil || e.facebook != nil || e.website != nil || e.twitter != nil {
                            FramedTitle(title: "Social Handles", image: "person.2.crop.square.stack.fill", primary: primary, secondary: secondary)
                            HStack(spacing: 17) {
                                if let web = e.website {
                                    Link(destination: URL(string: web)!) {
                                        Image("web")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 30, height: 30)
                                    }
                                }
                                if let insta = e.insta {
                                    Link(destination: URL(string: insta)!) {
                                        Image("insta")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 30, height: 30)
                                    }
                                }
                                if let fb = e.facebook {
                                    Link(destination: URL(string: fb)!) {
                                        Image("fb")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 30, height: 30)
                                    }
                                }
                                if let twit = e.twitter {
                                    Link(destination: URL(string: twit)!) {
                                        Image("twit")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 30, height: 30)
                                    }
                                }
                                Spacer()
                            }
                            .padding(.top, 17)
                            .padding(.bottom, 17)
                        }
                    }
                    Group {
                        if e.registrationLink != nil {
                            HStack {
                                Spacer()
                                Link(destination: URL(string: e.registrationLink!) ?? URL(string: "https://dumacollective.com/404")!) {
                                    Text("Register Now")
                                        .font(Font.custom("Ubuntu-Bold", size: 17))
                                        .padding(.vertical, 10)
                                        .padding(.horizontal, 8)
                                }
                                Spacer()
                            }
                            .foregroundColor(secondary == nil ? Color("Background") : secondary)
                            .background(primary == nil ? Color("Font") : primary)
                            .cornerRadius(5)
                            .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
                        }
                    }

                    Spacer()
                }
                .padding(.horizontal, 17)
                .padding(.bottom, 100)
            }
            .smoothAnimation()
            .foregroundColor(primary == nil ? Color("Font") : primary)
            .font(Font.custom("Ubuntu-Light", size: 14))
            .background(secondary == nil ? Color("Background") : secondary)
            .ignoresSafeArea()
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
