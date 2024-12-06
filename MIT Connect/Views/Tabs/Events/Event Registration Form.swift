//  Event Registration Form.swift
//  MIT Connect

//  Created by Dhruv Gupta on 22/02/23.

import SwiftUI

struct Event_Registration_Form: View {
    @EnvironmentObject var model: ViewModel
    @State var event = Event(title: "", subtitle: "", date: Date(), channels: "", location: nil, content: ["", ""], image: "", registrationLink: nil, description: "", subevents: nil, website: nil, insta: nil, twitter: nil, facebook: nil, theme: nil, isApproved: false)
    @Binding var isEventRegShowing: Bool
    @State var isToastPresenting = false
    @State private var isUploading = false

    // Counts
    @State var paragraphCount = 2
    @State var subeventsCount = 0

    // Conditions
    @State var userWantsSubEvents = true
    @State var userWantsTheme = false
    @State var insta = ""
    @State var fb = ""
    @State var web = ""
    @State var discord = ""
    @State var twit = ""
    @State var linkedin = ""
    @State var regLink = ""

    // Colors
    @State var primary = Color("Font")
    @State var background = Color("Background")

    // Image Picker
    @State var isImagePickerShowing = false
    @State var isSBImagePickerShowing = false

    // Image
    @State var image = UIImage()

    // Subevents
    @State var currentSubevent = 0 // TODO: Change this
    @State var subeventName = ""
    @State var subeventSubtitle = ""
    @State var subeventLink = ""
    @State var subeventDate = Date()
    @State var subeventImage = UIImage()

    var body: some View {
        ZStack(alignment: .topLeading) {
            NavigationView {
                Form {
                    // Basic Details
                    Section {
                        TextField("Event Name", text: $event.title)

                        TextField("Event Subtitle", text: $event.subtitle)

                        TextField("Event Channels", text: $event.channels)

                        DatePicker("Event Date", selection: $event.date)
                            .datePickerStyle(.graphical)

                        HStack {
                            TextField("Event Registration Link", text: $regLink)
                            Button {
                                event.registrationLink = regLink
                            } label: {
                                Text("Submit")
                            }
                        }
                        .padding(.vertical, 5)

                    } header: {
                        Text("Basic Details")
                            .padding(.vertical, 5)
                    }
                    .padding(.top, 30)

                    // Short Description
                    Section {
                        TextEditor(text: $event.description)
                            .frame(height: 100)
                            .padding(.vertical, 5)

                    } header: {
                        Text("Short Description")
                            .padding(.vertical, 5)
                    }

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
                                    event.content.removeAll()
                                    for _ in 1 ... paragraphCount {
                                        event.content.append("")
                                    }
                                }
                            } label: {
                                Text("Update")
                                    .padding(.leading)
                            }
                        }
                        ForEach(0 ..< event.content.count, id: \.self) { index in
                            TextEditor(text: $event.content[index])
                                .frame(height: 100)
                                .padding(.vertical, 5)
                        }

                    } header: {
                        Text("Long Description")
                            .padding(.vertical, 5)
                    }

                    // Theme
                    Section {
                        Toggle("Enable Custom Colors", isOn: $userWantsTheme)
                            .padding(.vertical, 5)

                        if userWantsTheme {
                            ColorPicker("Foreground Color", selection: $primary)
                                .padding(.vertical, 5)
                            ColorPicker("Background Color", selection: $background)
                                .padding(.vertical, 5)

                            HStack {
                                Spacer()
                                Text("Sample Text")
                                    .padding()
                                Spacer()
                            }
                            .foregroundColor(primary)
                            .background(background)
                            .cornerRadius(10)
                            .padding(.vertical, 5)
                        }

                    } header: {
                        Text("Theme")
                            .padding(.vertical, 5)
                    }

                    // Cover Image
                    Section {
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
                                Text("Upload Cover Image")
                                    .padding()
                            }
                        }
                        .padding(.vertical, 5)
                    } header: {
                        Text("Cover Image")
                            .padding(.vertical, 5)
                    }

                    // Subevents
                    Section {
                        HStack {
                            Stepper(value: $subeventsCount, in: 0 ... 20) {
                                Text(subeventsCount == 1 ? String(subeventsCount) + " Subevent" : String(subeventsCount) + " Subevents")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)
                            }
                            Button {
                                DispatchQueue.main.async {
                                    if event.subevents == nil {
                                        event.subevents = [Subevent]()
                                    } else {
                                        event.subevents!.removeAll()
                                    }

                                    for _ in 1 ..< subeventsCount {
                                        event.subevents!.append(Subevent(title: "", image: nil, subtitle: "", date: Date(), registrationLink: nil))
                                        currentSubevent = 1
                                    }
                                }
                            } label: {
                                Text("Update")
                                    .padding(.leading)
                            }
                        }
                        .padding(.vertical, 5)
                        if subeventsCount > 0 {
                            TextField("Subevent Name", text: $subeventName)
                                .padding(.vertical, 5)
                            TextField("Subevent Subtitle", text: $subeventSubtitle)
                                .padding(.vertical, 5)

                            TextField("Registration Link", text: $subeventLink)

                            VStack {
                                HStack {
                                    Spacer()
                                    Image(uiImage: subeventImage)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 200)
                                        .cornerRadius(10)
                                    Spacer()
                                }

                                Button {
                                    isSBImagePickerShowing = true
                                } label: {
                                    Text("Upload Subevent Image")
                                        .padding()
                                }
                            }
                            .padding(.vertical, 5)

                            DatePicker("Date", selection: $subeventDate)
                                .padding(.vertical, 5)

                            Button {
                                DispatchQueue.main.async {
                                    if event.subevents != nil {
                                        if subeventImage.cgImage != nil {
                                            model.uploadImageToStorage(image: subeventImage, address: "Events/\(event.title)", imageName: subeventName) { url in
                                                event.subevents!.append(Subevent(title: subeventName, image: url, subtitle: subeventSubtitle, date: subeventDate, registrationLink: subeventLink == "" ? nil : subeventLink))

                                                subeventName = ""
                                                subeventSubtitle = ""
                                                subeventImage = UIImage()
                                                subeventLink = ""
                                                currentSubevent += 1
                                            }
                                        } else {
                                            event.subevents!.append(Subevent(title: subeventName, image: nil, subtitle: subeventSubtitle, date: subeventDate, registrationLink: subeventLink == "" ? nil : subeventLink))

                                            subeventName = ""
                                            subeventSubtitle = ""
                                            subeventImage = UIImage()
                                            subeventLink = ""
                                            currentSubevent += 1
                                        }
                                    } else {
                                        event.subevents = [Subevent]()
                                        if subeventImage.cgImage != nil {
                                            model.uploadImageToStorage(image: subeventImage, address: "Events/\(event.title)", imageName: subeventName) { url in
                                                event.subevents!.append(Subevent(title: subeventName, image: url, subtitle: subeventSubtitle, date: subeventDate, registrationLink: subeventLink == "" ? nil : subeventLink))

                                                subeventName = ""
                                                subeventSubtitle = ""
                                                subeventImage = UIImage()
                                                subeventLink = ""
                                                currentSubevent += 1
                                            }
                                        } else {
                                            event.subevents!.append(Subevent(title: subeventName, image: nil, subtitle: subeventSubtitle, date: subeventDate, registrationLink: subeventLink == "" ? nil : subeventLink))

                                            subeventName = ""
                                            subeventSubtitle = ""
                                            subeventImage = UIImage()
                                            subeventLink = ""
                                            currentSubevent += 1
                                        }
                                    }
                                }

                            } label: {
                                HStack {
                                    Spacer()
                                    Text("Submit")
                                    Spacer()
                                }
                                .padding()
                                .foregroundColor(primary)
                                .background(background)
                                .cornerRadius(10)
                            }
                            .disabled(currentSubevent == subeventsCount + 1)
                            .padding(.vertical, 5)
                        }

                    } header: {
                        Text("Subevents")
                            .padding(.vertical, 5)
                    }
                    Group {
                        // Social Connections
                        Section {
                            HStack {
                                TextField("Instagram Link", text: $insta)
                                Button {
                                    event.insta = insta
                                } label: {
                                    Text("Submit")
                                }
                            }
                            .padding(.vertical, 5)

                            HStack {
                                TextField("Facebook Link", text: $fb)
                                Button {
                                    event.facebook = fb
                                } label: {
                                    Text("Submit")
                                }
                            }
                            .padding(.vertical, 5)

                            HStack {
                                TextField("Website Link", text: $web)
                                Button {
                                    event.website = web
                                } label: {
                                    Text("Submit")
                                }
                            }
                            .padding(.vertical, 5)

                            HStack {
                                TextField("Twitter Link", text: $twit)
                                Button {
                                    event.twitter = twit
                                } label: {
                                    Text("Submit")
                                }
                            }
                            .padding(.vertical, 5)

                        } header: {
                            Text("Social Connections")
                                .padding(.vertical, 5)
                        }
                        HStack {
                            Spacer()
                            Button {
                                isUploading = true
                                DispatchQueue.main.async {
                                    model.uploadEventData(event, userWantsTheme: userWantsTheme, image: image, primary: primary, background: background) { event in
                                        model.uploadEvent(event) {
                                            withAnimation(.easeInOut(duration: 0.8)) {
                                                isUploading = false
                                                isToastPresenting = true
                                            }
                                        }
                                    }
                                }

                            } label: {
                                Text("Finish")
                            }
                            Spacer()
                        }
                        .disabled(image.cgImage == nil)
                    }
                }
            }

            HStack(alignment: .bottom) {
                Button {
                    isEventRegShowing = false
                } label: {
                    Image(systemName: "chevron.backward.circle.fill")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 32)
                        .foregroundColor(Color.primary)
                        .padding(.horizontal)
                }

                Spacer()

                Button {
                    model.logout()
                } label: {
                    Text("L O G O U T")
                        .foregroundColor(Color.primary)
                        .padding(.horizontal)
                        .font(Font.custom("Ubuntu-Light", size: 20))
                }
            }
        }
        .animation(.easeInOut, value: 0.8)
        .font(Font.custom("Ubuntu-Regular", size: 16))
        .sheet(isPresented: $isImagePickerShowing) {
            ImagePicker(sourceType: .photoLibrary, selectedImage: $image)
        }
        .sheet(isPresented: $isSBImagePickerShowing) {
            ImagePicker(sourceType: .photoLibrary, selectedImage: $subeventImage)
        }
        .toast(isPresenting: $isToastPresenting) {
            AlertToast(type: .complete(Color.primary), title: "Uploaded")
        }
        .toast(isPresenting: $isUploading) {
            AlertToast(type: .loading)
        }
    }
}

struct Event_Registration_Form_Previews: PreviewProvider {
    static var previews: some View {
        Event_Registration_Form(isEventRegShowing: .constant(true))
    }
}
