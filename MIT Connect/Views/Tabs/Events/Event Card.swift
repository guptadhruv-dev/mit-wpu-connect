//  Test.swift
//  MIT Connect

//  Created by Dhruv Gupta on 05/02/23.

import SwiftUI

struct Event_Card: View {
    @EnvironmentObject var viewModel: ViewModel
    var event: Event
    @State var reminderSet = false
    @Binding var isToastPresenting: Bool
    var primary: Color?
    var secondary: Color?

    var body: some View {
        VStack(spacing: 0) {
            AsyncImage(url: URL(string: event.image)) { phase in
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

            VStack(alignment: .leading, spacing: 5) {
                HStack(alignment: .center, spacing: 0) {
                    HStack(alignment: .center) {
                        Image(systemName: "calendar")
                            .resizable()
                            .frame(width: 16, height: 16)

                        Text(event.date.formatted(date: .complete, time: .omitted))
                            .lineLimit(1)
                    }
                    Spacer()
                    HStack(alignment: .center, spacing: 8) {
                        Text(event.date.formatted(date: .omitted, time: .shortened))
                            .lineLimit(1)
                        Image(systemName: "clock.fill")
                            .resizable()
                            .frame(width: 16, height: 16)
                    }
                }
                .font(Font.custom("Ubuntu-Light", size: 14))
                .padding(.vertical, 8)

                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(primary == nil ? Color("Navigation Bar") : primary)

                VStack(alignment: .center, spacing: 2) {
                    Text(event.title)
                        .font(Font.custom("Ubuntu-Bold", size: 26))
                        .multilineTextAlignment(.center)
                    HStack { Spacer() }
                    Text(event.subtitle)
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.vertical, 8)

                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(primary == nil ? Color("Navigation Bar") : primary)

                Text(event.description)
                    .padding(.vertical, 8)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                HStack { Spacer() }
            }
            .padding(.horizontal, 17)
            .padding(.vertical, 10)
            .foregroundColor(primary == nil ? Color("Navigation Bar") : primary)

            Button {
                viewModel.setReminder(event: event) {
                    isToastPresenting = true
                    reminderSet = true
                }

            } label: {
                HStack(alignment: .center, spacing: 6) {
                    Spacer()
                    Text(reminderSet == true ? "Reminder Already Set" : "Set a Reminder")
                        .bold()
                    Image(systemName: "calendar.badge.clock")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 15, height: 15)

                    Spacer()
                }
                .foregroundColor(secondary == nil ? Color("Background") : secondary)
                .padding(12)
                .background(primary == nil ? Color("Navigation Bar") : primary)
            }
            .disabled(reminderSet)
        }
        .smoothAnimation()
        .background(secondary == nil ? Color("Overlay") : secondary)
        .cornerRadius(10)
        .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
        .font(Font.custom("Ubuntu-Light", size: 14))
    }
}
