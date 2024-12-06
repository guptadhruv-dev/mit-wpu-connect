//  AnnouncementRegistration.swift
//  MIT Connect

//  Created by Dhruv Gupta on 25/02/23.

import SwiftUI

struct Announcement_Registration_Form: View {
    @EnvironmentObject var model: ViewModel
    @State var announcement = Announcement(image: nil, title: "", subtitle: "", content: ["", ""], link: nil, buttonText: nil, date: Date(), channels: ["", ""], priority: nil, isApproved: false)
    @Binding var isRegShowing: Bool

    // Counts
    @State var paragraphCount = 2
    @State var channelCount = 2

    // Conditions
    @State var userWantsImage = true
    @State var isUploading = false

    // Image Picker
    @State var isImagePickerShowing = false

    // Image
    @State var image = UIImage()
    @State var isToastPresenting = false

    // Text
    @State var btText = ""
    @State var link = ""

    @State var disabled = false

    var body: some View {
        ZStack(alignment: .topLeading) {
            NavigationView {
                Form {
                    // Basic Details
                    Section {
                        TextField("Announcement Title", text: $announcement.title)

                        TextField("Announcement Subtitle", text: $announcement.subtitle)

                        DatePicker("Date", selection: $announcement.date)
                            .datePickerStyle(.graphical)

                    } header: {
                        Text("Basic Details")
                            .padding(.vertical, 5)
                    }
                    .padding(.top, 30)

                    // Long Description
                    Section {
                        HStack {
                            Stepper(value: $paragraphCount, in: 1 ... 20) {
                                Text(paragraphCount == 1 ? String(paragraphCount) + " Paragraph" : String(paragraphCount) + " Paragraphs")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)
                            }
                            .padding(.vertical, 5)
                            Button {
                                DispatchQueue.main.async {
                                    announcement.content.removeAll()
                                    for _ in 1 ... paragraphCount {
                                        announcement.content.append("")
                                    }
                                }
                            } label: {
                                Text("Update")
                                    .padding(.leading)
                            }
                        }
                        ForEach(0 ..< announcement.content.count, id: \.self) { index in
                            TextEditor(text: $announcement.content[index])
                                .frame(height: 100)
                                .padding(.vertical, 5)
                        }

                    } header: {
                        Text("Long Description")
                            .padding(.vertical, 5)
                    }

                    Group {
                        Section {
                            HStack {
                                Stepper(value: $channelCount, in: 0 ... 20) {
                                    Text(channelCount == 1 ? String(channelCount) + " Channel" : String(channelCount) + " Channels")
                                        .lineLimit(1)
                                        .minimumScaleFactor(0.5)
                                }
                                Button {
                                    DispatchQueue.main.async {
                                        announcement.channels.removeAll()
                                        for _ in 0 ..< channelCount {
                                            announcement.channels.append("")
                                        }
                                    }

                                } label: {
                                    Text("Update")
                                        .padding(.leading)
                                }
                            }
                            .padding(.vertical, 5)

                            ForEach(0 ..< announcement.channels.count, id: \.self) { index in
                                TextField("Channel \(index + 1)", text: $announcement.channels[index])
                                    .padding(.vertical, 5)
                            }

                        } header: {
                            Text("Channels")
                                .padding(.vertical, 5)
                        }

                        Section {
                            Toggle("Announcement Image", isOn: $userWantsImage)
                                .padding(.vertical, 5)
                            if userWantsImage {
                                VStack {
                                    HStack {
                                        Spacer()
                                        Image(uiImage: image)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(height: 200)
                                            .cornerRadius(10)
                                        Spacer()
                                    }

                                    Button {
                                        isImagePickerShowing = true
                                    } label: {
                                        Text("Upload Image")
                                            .padding()
                                    }
                                }
                                .padding(.vertical, 5)
                            }
                        } header: {
                            Text("Image")
                                .padding(.vertical, 5)
                        }
                    }

                    Section {
                        HStack {
                            TextField("Link to Redirect", text: $link)
                            Button {
                                announcement.link = link
                            } label: {
                                Text("Submit")
                            }
                        }
                        .padding(.vertical, 5)

                        if announcement.link != nil {
                            HStack {
                                TextField("Button Text", text: $btText)
                                Button {
                                    announcement.buttonText = btText
                                } label: {
                                    Text("Submit")
                                }
                            }
                            .padding(.vertical, 5)
                        }

                    } header: {
                        Text("Redirecting Link")
                            .padding(.vertical, 5)
                    }

                    HStack {
                        Spacer()
                        Button {
                            isUploading = true
                            DispatchQueue.main.async {
                                if image.cgImage != nil {
                                    model.uploadImageToStorage(image: image, address: "Announcements/", imageName: announcement.title) { url in
                                        announcement.image = url
                                        model.uploadAnn(announcement) {
                                            withAnimation(.easeInOut(duration: 0.8)) {
                                                model.storeButtonPressLog()
                                                isUploading = false
                                                isToastPresenting = true
                                            }
                                        }
                                    }
                                } else {
                                    model.uploadAnn(announcement) {
                                        withAnimation(.easeInOut(duration: 0.8)) {
                                            model.storeButtonPressLog()
                                            isUploading = false
                                            isToastPresenting = true
                                            disabled = true
                                        }
                                    }
                                }
                            }

                        } label: {
                            Text(model.isButtonPressAllowed() ? "Finish" : "Response Submitted")
                        }
                        .disabled((userWantsImage && image.cgImage == nil) || !model.isButtonPressAllowed() || disabled)
                        Spacer()
                    }
                }
            }

            HStack(alignment: .bottom) {
                Button {
                    isRegShowing = false
                } label: {
                    Image(systemName: "chevron.backward.circle.fill")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 32)
                        .foregroundColor(Color.primary)
                        .padding(.horizontal)
                }

                Spacer()
            }
        }
        .animation(.easeInOut, value: 0.8)
        .font(Font.custom("Ubuntu-Regular", size: 16))
        .sheet(isPresented: $isImagePickerShowing) {
            ImagePicker(sourceType: .photoLibrary, selectedImage: $image)
        }
        .toast(isPresenting: $isToastPresenting) {
            AlertToast(type: .complete(Color.primary), title: "Uploaded")
        }
        .toast(isPresenting: $isUploading) {
            AlertToast(type: .loading)
        }
    }
}

struct AnnouncementRegistration_Previews: PreviewProvider {
    static var previews: some View {
        Announcement_Registration_Form(isRegShowing: .constant(true))
    }
}
