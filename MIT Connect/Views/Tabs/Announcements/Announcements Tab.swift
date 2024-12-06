//  Announcements Tab.swift
//  MIT Connect

//  Created by Dhruv Gupta on 28/09/22.

import SwiftUI

struct Announcements_Tab: View {
    @EnvironmentObject var viewModel: ViewModel
    @State var isSheetShowing = false
    @State var isDirecShowing = false
    @State var isRegShowing = false
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack {
                Image("Home 1")
                    .resizable()
                    .scaledToFill()
                    .clipped()
                    .frame(height: UIScreen.main.bounds.height * 0.4)

                HStack {
                    Text("Good")
                        .bold()
                    Text(viewModel.findMessage())
                        .bold()
                }
                .padding(.horizontal)
                .font(Font.custom("Ubuntu-Light", size: 30))
                .padding(.vertical)
                .background(Color("Background"))
                .cornerRadius(10)
                .padding(.top, -15)
                .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
            }

            // MARK: - Content

            if !viewModel.announcements.isEmpty {
                VStack(alignment: .center) {
                    HStack(spacing: 15) {
                        Button {
                            UIApplication.shared.open(URL(string: "https://mitwpu.edu.in")!)
                        } label: {
                            Image("web")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 28, height: 28)
                        }

                        Button {
                            UIApplication.shared.open(URL(string: "tel://+912071177104")!)
                        } label: {
                            Image(systemName: "phone.fill")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 26, height: 26)
                        }

                        Button {
                            isDirecShowing = true
                        } label: {
                            Image(systemName: "location.fill")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 26, height: 26)
                        }
                        Button {
                            isRegShowing = true
                        } label: {
                            Image(systemName: "plus.rectangle.fill.on.rectangle.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 27, height: 27)
                        }
                    }
                    .padding(.vertical)

                    VStack {
                        // Channels
                        ScrollView(.horizontal) {
                            HStack {
                                ForEach(viewModel.channels, id: \.self) { channel in

                                    let condition = viewModel.selectedChannels.contains(channel)
                                    Button {
                                        if !condition {
                                            DispatchQueue.main.async {
                                                viewModel.selectedChannels.append(channel)
                                                viewModel.channels.sort(by: viewModel.channelSorter)
                                            }
                                        } else {
                                            DispatchQueue.main.async {
                                                for index in 0 ..< viewModel.selectedChannels.count {
                                                    if index <= viewModel.selectedChannels.count - 1 {
                                                        if viewModel.selectedChannels[index] == channel {
                                                            viewModel.selectedChannels.removeAll(where: { $0 == channel })
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        DispatchQueue.main.async {
                                            viewModel.announcementFilter()
                                        }

                                    } label: {
                                        Text(channel)
                                            .foregroundColor(condition ? Color("Background") : Color("Navigation Bar"))
                                            .padding(8)
                                            .background(condition ? Color("Navigation Bar") : Color("Accent"))
                                            .cornerRadius(5)
                                    }
                                }
                            }
                            .padding(.bottom, 10)
                            .padding(.trailing, 17)
                        }
                        .font(Font.custom("Ubuntu-Bold", size: 16))

                        ForEach(viewModel.filteredAnnouncements) { announcement in
                            if announcement.isApproved {
                                Button {
                                    withAnimation(.easeInOut(duration: 0.8)) {
                                        viewModel.selectedAnnouncement = announcement
                                        isSheetShowing = true
                                    }
                                } label: {
                                    Announcement_Preview(announcement: announcement)
                                }
                            }
                        }
                    }
                    .padding(.bottom, 190)
                }
                .animation(.easeInOut, value: 0.5)
                .padding(.horizontal, 17)
            } else {
                ZStack {
                    VStack(alignment: .leading, spacing: 20) {
                        ForEach(0 ... 5, id: \.self) { _ in

                            HStack(spacing: 20) {
                                ShimmerEffectBox()
                                    .clipShape(Circle())
                                    .frame(width: 50, height: 50)
                                    .cornerRadius(10)

                                ShimmerEffectBox()
                                    .frame(height: 50)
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
        .foregroundColor(Color("Font"))
        .ignoresSafeArea(.all, edges: [.top, .bottom])
        .background(
            Color("Background")
                .ignoresSafeArea())
        .fullScreenCover(isPresented: $isRegShowing) {
            Announcement_Registration_Form(isRegShowing: $isRegShowing)
        }
        .sheet(isPresented: $isSheetShowing) {
            if viewModel.selectedAnnouncement != nil {
                HalfSheet(detents: viewModel.selectedAnnouncement!.image == nil ? [.medium()] : [.medium(), .large()]) {
                    Announcement_Sheet()
                }
                .ignoresSafeArea()
            }
        }
        .overlay(
            isSheetShowing ? OverlayView() : nil
        )
        .sheet(isPresented: $isDirecShowing) {
            HalfSheet(detents: [.medium(), .large()]) {
                LocDirectionsView(loc: Location(locationName: "MIT World Peace University", locationImageURL: "", locationDesc: "", locationDetailedDesc: "", locationLat: 18.51569, locationLong: 73.81537))
                    .ignoresSafeArea()
            }
            .ignoresSafeArea()
        }
    }
}

struct HalfSheet<Content>: UIViewControllerRepresentable where Content: View {
    private let content: Content
    private let detents: [UISheetPresentationController.Detent]

    @inlinable init(detents: [UISheetPresentationController.Detent] = [.medium(), .large()], @ViewBuilder content: () -> Content) {
        self.detents = detents
        self.content = content()
    }

    func makeUIViewController(context _: Context) -> HalfSheetController<Content> {
        return HalfSheetController(rootView: content, detents: detents)
    }

    func updateUIViewController(_: HalfSheetController<Content>, context _: Context) {}
}

class HalfSheetController<Content>: UIHostingController<Content> where Content: View {
    let detents: [UISheetPresentationController.Detent]

    init(rootView: Content, detents: [UISheetPresentationController.Detent]) {
        self.detents = detents
        super.init(rootView: rootView)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        if let presentation = sheetPresentationController {
            presentation.prefersGrabberVisible = true
            presentation.detents = detents
            presentation.largestUndimmedDetentIdentifier = detents.first?.identifier
        }
    }
}

struct OverlayView: View {
    var body: some View {
        Color.black.opacity(0.5)
            .ignoresSafeArea()
    }
}
