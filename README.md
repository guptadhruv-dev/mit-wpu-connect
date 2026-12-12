# MIT-WPU Connect

An iPhone app for students at MIT World Peace University in Pune, India. It puts campus announcements, events, clubs and directions in one place. Built with SwiftUI and Firebase.

## What's in it

- **Announcements:** campus news, with a form for posting new ones.
- **Events:** search, event details, smaller events within a larger one, and a button to add an event to your iPhone reminders.
- **Communities:** a page for each club with its achievements and contact details.
- **Campus directions:** a map of campus locations, with routes from Apple Maps.
- **About:** courses, university history and leadership.

## How it's built

- **SwiftUI** for every screen
- **Firebase** for sign-in (Authentication), data (Firestore) and images (Storage)
- **MapKit** and **Core Location** for campus directions

## Build it

Requires Xcode and iOS 16 or later. The app needs its own Firebase project: add your `GoogleService-Info.plist` to the app target before you run it. That file isn't included here.

The pop-up messages use [AlertToast](https://github.com/elai950/AlertToast) by Elai Zuberman.
