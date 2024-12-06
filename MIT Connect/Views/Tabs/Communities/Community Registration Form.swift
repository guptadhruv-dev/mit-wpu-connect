//  Community Registration Form.swift
//  MIT Connect

//  Created by Dhruv Gupta on 21/02/23.

import SwiftUI

struct Community_Registration_Form: View {
    @State private var isUploading = false
    @EnvironmentObject var model: ViewModel
    @State var community = Community(isApproved: false, shortDesc: "", name: "", caption: "", coverImage: "", phone: ["", ""], email: ["", ""], logo: [""], description: ["", ""], priority: nil, theme: nil)
    @Binding var isCommunityRegShowing: Bool
    @State var isToastPresenting = false

    // Counts
    @State var paragraphCount = 2
    @State var phoneNumCount = 2
    @State var emailCount = 2
    @State var executivesCount = 0
    @State var achievementsCount = 0

    // Conditions
    @State var userWantsTheme = true
    @State var userWantsDMLogo = false
    @State var insta = ""
    @State var fb = ""
    @State var web = ""
    @State var discord = ""
    @State var twit = ""
    @State var linkedin = ""

    // Colors
    @State var primary = Color("Font")
    @State var background = Color("Background")

    // Image Pickers
    @State var isLMLogoImagePickerShowing = false
    @State var isDMLogoImagePickerShowing = false
    @State var isCoverImagePickerShowing = false
    @State var isExecutiveImagePickerShowing = false
    @State var isAchievementImagePickerShowing = false

    // Images
    @State var LMLogo = UIImage()
    @State var DMLogo = UIImage()
    @State var CoverImage = UIImage()

    // Executive
    @State var currentExecutive = 0 // TODO: Change this
    @State var executiveName = ""
    @State var executiveDesignation = ""
    @State var executiveImage = UIImage()

    // Achievements
    @State var currentAchievement = 0 // TODO: Change this
    @State var achievementContent = ""
    @State var achievementImage = UIImage()

    var body: some View {
        ZStack(alignment: .topLeading) {
            NavigationView {
                Form {
                    // Basic Details
                    Section {
                        TextField("Community Name", text: $community.name)
                        TextField("Community Subtitle", text: $community.caption)
                    } header: {
                        Text("Basic Details")
                            .padding(.vertical, 5)
                    }
                    .padding(.top, 30)

                    // Short Description
                    Section {
                        TextEditor(text: $community.shortDesc)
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
                                    community.description.removeAll()
                                    for _ in 1 ... paragraphCount {
                                        community.description.append("")
                                    }
                                }
                            } label: {
                                Text("Update")
                                    .padding(.leading)
                            }
                        }
                        ForEach(0 ..< community.description.count, id: \.self) { index in
                            TextEditor(text: $community.description[index])
                                .frame(height: 100)
                                .padding(.vertical, 5)
                        }

                    } header: {
                        Text("Long Description")
                            .padding(.vertical, 5)
                    }

                    // Phone
                    Section {
                        HStack {
                            Stepper(value: $phoneNumCount, in: 1 ... 5) {
                                Text(phoneNumCount == 1 ? String(phoneNumCount) + " Number" : String(phoneNumCount) + " Numbers")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)
                            }
                            .padding(.vertical, 5)
                            Button {
                                DispatchQueue.main.async {
                                    community.phone.removeAll()
                                    for _ in 1 ... phoneNumCount {
                                        community.phone.append("")
                                    }
                                }
                            } label: {
                                Text("Update")
                                    .padding(.leading)
                            }
                        }
                        ForEach(0 ..< community.phone.count, id: \.self) { index in

                            TextField("Contact Number \(index + 1)", text: $community.phone[index])
                                .padding(.vertical, 5)
                        }

                    } header: {
                        Text("Contact Number")
                            .padding(.vertical, 5)
                    }

                    // Email
                    Section {
                        HStack {
                            Stepper(value: $emailCount, in: 1 ... 5) {
                                Text(emailCount == 1 ? String(emailCount) + " Email" : String(emailCount) + " Emails")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)
                            }
                            .padding(.vertical, 5)
                            Button {
                                DispatchQueue.main.async {
                                    community.email.removeAll()
                                    for _ in 1 ... emailCount {
                                        community.email.append("")
                                    }
                                }
                            } label: {
                                Text("Update")
                                    .padding(.leading)
                            }
                        }
                        ForEach(0 ..< community.email.count, id: \.self) { index in

                            TextField("Contact Email \(index + 1)", text: $community.email[index])
                                .padding(.vertical, 5)
                        }

                    } header: {
                        Text("Contact Email")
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

                    // Logo
                    Section {
                        Toggle("Dark Mode Logo", isOn: $userWantsDMLogo)
                            .padding(.vertical, 5)

                        VStack {
                            HStack {
                                Spacer()
                                Image(uiImage: LMLogo)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 200)
                                    .cornerRadius(10)
                                Spacer()
                            }

                            Button {
                                isLMLogoImagePickerShowing = true
                            } label: {
                                Text("Upload Default Logo")
                                    .padding()
                            }
                        }
                        .padding(.vertical, 5)
                        if userWantsDMLogo {
                            VStack {
                                HStack {
                                    Spacer()
                                    Image(uiImage: DMLogo)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 200)
                                        .cornerRadius(10)
                                    Spacer()
                                }

                                Button {
                                    isDMLogoImagePickerShowing = true
                                } label: {
                                    Text("Upload Dark Mode Logo")
                                        .padding()
                                }
                            }
                        }
                    } header: {
                        Text("Logo")
                            .padding(.vertical, 5)
                    }

                    // Cover Image
                    Section {
                        VStack {
                            HStack {
                                Spacer()
                                Image(uiImage: CoverImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 200)
                                    .cornerRadius(10)
                                Spacer()
                            }
                            Button {
                                isCoverImagePickerShowing = true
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

                    // Executives
                    Section {
                        HStack {
                            Stepper(value: $executivesCount, in: 0 ... 20) {
                                Text(executivesCount == 1 ? String(executivesCount) + " Executive" : String(executivesCount) + " Executives")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)
                            }
                            Button {
                                DispatchQueue.main.async {
                                    if community.executives == nil {
                                        community.executives = [Executive]()
                                    } else {
                                        community.executives!.removeAll()
                                    }

                                    for _ in 0 ..< executivesCount {
                                        community.executives!.append(Executive(image: "", name: "", designation: "", priority: nil))
                                        currentExecutive = 1
                                    }
                                }
                            } label: {
                                Text("Update")
                                    .padding(.leading)
                            }
                        }
                        .padding(.vertical, 5)
                        if currentExecutive > 0 {
                            TextField("Name", text: $executiveName)
                                .padding(.vertical, 5)
                            TextField("Designation", text: $executiveDesignation)
                                .padding(.vertical, 5)
                            VStack {
                                HStack {
                                    Spacer()
                                    Image(uiImage: executiveImage)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 200)
                                        .cornerRadius(10)
                                    Spacer()
                                }

                                Button {
                                    isExecutiveImagePickerShowing = true
                                } label: {
                                    Text("Upload Executive Image")
                                        .padding()
                                }
                            }
                            .padding(.vertical, 5)

                            Button {
                                DispatchQueue.main.async {
                                    if community.executives != nil {
                                        model.uploadImageToStorage(image: executiveImage, address: "Communities/\(community.name)", imageName: executiveName) { url in
                                            community.executives!.append(Executive(image: url, name: executiveName, designation: executiveDesignation, priority: nil))
                                            executiveName = ""
                                            executiveDesignation = ""
                                            executiveImage = UIImage()
                                            currentExecutive += 1
                                        }

                                    } else {
                                        model.uploadImageToStorage(image: executiveImage, address: "Communities/\(community.name)", imageName: executiveName) { url in
                                            community.executives = [Executive]()
                                            community.executives!.append(Executive(image: url, name: executiveName, designation: executiveDesignation, priority: nil))
                                            executiveName = ""
                                            executiveDesignation = ""
                                            executiveImage = UIImage()
                                            currentExecutive += 1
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
                            .disabled(currentExecutive > executivesCount)
                            .padding(.vertical, 5)
                        }

                    } header: {
                        Text("Executives")
                            .padding(.vertical, 5)
                    }
                    Group {
                        // Achievements
                        Section {
                            HStack {
                                Stepper(value: $achievementsCount, in: 0 ... 20) {
                                    Text(achievementsCount == 1 ? String(achievementsCount) + " Achievement" : String(achievementsCount) + " Achievements")
                                        .lineLimit(1)
                                        .minimumScaleFactor(0.5)
                                }
                                Button {
                                    DispatchQueue.main.async {
                                        if community.achievements == nil {
                                            community.achievements = [Achievement]()
                                        } else {
                                            community.achievements!.removeAll()
                                        }

                                        for _ in 0 ..< achievementsCount {
                                            community.achievements!.append(Achievement(image: nil, description: ""))
                                            currentAchievement = 1
                                        }
                                    }
                                } label: {
                                    Text("Update")
                                        .padding(.leading)
                                }
                            }
                            .padding(.vertical, 5)

                            if currentAchievement > 0 && achievementsCount > 0 {
                                Text("Achievement Description")
                                    .padding(.vertical, 5)
                                TextEditor(text: $achievementContent)
                                    .frame(height: 100)
                                    .padding(.vertical, 5)
                                VStack {
                                    HStack {
                                        Spacer()
                                        Image(uiImage: achievementImage)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(height: 200)
                                            .cornerRadius(10)
                                        Spacer()
                                    }

                                    Button {
                                        isAchievementImagePickerShowing = true
                                    } label: {
                                        Text("Upload Achievement Image")
                                            .padding()
                                    }
                                }
                                .padding(.vertical, 5)

                                Button {
                                    DispatchQueue.main.async {
                                        if community.achievements != nil {
                                            model.uploadImageToStorage(image: achievementImage, address: "Communities/\(community.name)/Achievements", imageName: "Achievement" + String(currentAchievement)) { url in
                                                community.achievements!.append(Achievement(image: url, description: achievementContent))
                                                achievementContent = ""
                                                achievementImage = UIImage()
                                                currentAchievement += 1
                                            }
                                        } else {
                                            community.achievements = [Achievement]()
                                            model.uploadImageToStorage(image: achievementImage, address: "Communities/\(community.name)/Achievements", imageName: "Achievement" + String(currentAchievement)) { url in
                                                community.achievements!.append(Achievement(image: url, description: achievementContent))
                                                achievementContent = ""
                                                achievementImage = UIImage()
                                                currentAchievement += 1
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
                                .disabled(currentAchievement > achievementsCount)
                                .padding(.vertical, 5)
                            }

                        } header: {
                            Text("Achievements")
                                .padding(.vertical, 5)
                        }

                        // Social Connections
                        Section {
                            HStack {
                                TextField("Instagram Link", text: $insta)
                                Button {
                                    community.insta = insta
                                } label: {
                                    Text("Submit")
                                }
                            }
                            .padding(.vertical, 5)

                            HStack {
                                TextField("Facebook Link", text: $fb)
                                Button {
                                    community.facebook = fb
                                } label: {
                                    Text("Submit")
                                }
                            }
                            .padding(.vertical, 5)

                            HStack {
                                TextField("Website Link", text: $web)
                                Button {
                                    community.website = web
                                } label: {
                                    Text("Submit")
                                }
                            }
                            .padding(.vertical, 5)

                            HStack {
                                TextField("Discord Link", text: $discord)
                                Button {
                                    community.discord = discord
                                } label: {
                                    Text("Submit")
                                }
                            }
                            .padding(.vertical, 5)

                            HStack {
                                TextField("Twitter Link", text: $twit)
                                Button {
                                    community.twitter = twit
                                } label: {
                                    Text("Submit")
                                }
                            }
                            .padding(.vertical, 5)

                            HStack {
                                TextField("LinkedIn Link", text: $linkedin)
                                Button {
                                    community.linkedin = linkedin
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
                                    model.uploadCommunityData(community, userWantsTheme: userWantsTheme, userWantsDMLogo: userWantsDMLogo, CoverImage: CoverImage, LMLogo: LMLogo, DMLogo: DMLogo, primary: primary, background: background) { community in
                                        model.uploadCommunity(community) {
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
                        .disabled(LMLogo.cgImage == nil || CoverImage.cgImage == nil)
                    }
                }
            }

            HStack(alignment: .bottom) {
                Button {
                    isCommunityRegShowing = false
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
        .sheet(isPresented: $isLMLogoImagePickerShowing) {
            ImagePicker(sourceType: .photoLibrary, selectedImage: $LMLogo)
        }
        .sheet(isPresented: $isDMLogoImagePickerShowing) {
            ImagePicker(sourceType: .photoLibrary, selectedImage: $DMLogo)
        }
        .sheet(isPresented: $isCoverImagePickerShowing) {
            ImagePicker(sourceType: .photoLibrary, selectedImage: $CoverImage)
        }
        .sheet(isPresented: $isExecutiveImagePickerShowing) {
            ImagePicker(sourceType: .photoLibrary, selectedImage: $executiveImage)
        }
        .sheet(isPresented: $isAchievementImagePickerShowing) {
            ImagePicker(sourceType: .photoLibrary, selectedImage: $achievementImage)
        }
        .toast(isPresenting: $isToastPresenting) {
            AlertToast(type: .complete(Color.primary), title: "Uploaded")
        }
        .toast(isPresenting: $isUploading) {
            AlertToast(type: .loading)
        }
    }
}

struct Community_Registration_Form_Previews: PreviewProvider {
    static var previews: some View {
        Community_Registration_Form(isCommunityRegShowing: .constant(true))
    }
}

struct ImagePicker: UIViewControllerRepresentable {
    @Environment(\.presentationMode) private var presentationMode
    var sourceType: UIImagePickerController.SourceType = .photoLibrary
    @Binding var selectedImage: UIImage

    func makeUIViewController(context: UIViewControllerRepresentableContext<ImagePicker>) -> UIImagePickerController {
        let imagePicker = UIImagePickerController()
        imagePicker.allowsEditing = false
        imagePicker.sourceType = sourceType
        imagePicker.delegate = context.coordinator

        return imagePicker
    }

    func updateUIViewController(_: UIImagePickerController, context _: UIViewControllerRepresentableContext<ImagePicker>) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        var parent: ImagePicker

        init(_ parent: ImagePicker) {
            self.parent = parent
        }

        func imagePickerController(_: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
            if let image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
                parent.selectedImage = image
            }

            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}
