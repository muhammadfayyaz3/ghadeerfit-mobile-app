# GhadeerFit iOS App

A simple iOS application that displays the GhadeerFit web app using WKWebView and Storyboard.

## Features

- Loads and displays https://ghadeerfit-frontend.vercel.app/ar
- Built using UIKit and Storyboard
- Shows loading indicator while page loads
- Error handling for failed page loads
- Supports both portrait and landscape orientations

## Requirements

- Xcode 15.0 or later
- iOS 15.0 or later
- Swift 5.0

## How to Run

1. Open `GhadeerFit.xcodeproj` in Xcode
2. Select a simulator or device
3. Click the Run button (or press Cmd+R)

## Project Structure

```
GhadeerFit/
├── GhadeerFit.xcodeproj/
│   └── project.pbxproj
└── GhadeerFit/
    ├── AppDelegate.swift
    ├── SceneDelegate.swift
    ├── ViewController.swift
    ├── Main.storyboard
    ├── LaunchScreen.storyboard
    ├── Info.plist
    └── Assets.xcassets/
```

## Implementation Details

- **ViewController.swift**: Contains the main logic for loading and displaying the web page using WKWebView
- **Main.storyboard**: Contains the UI layout with WKWebView and activity indicator
- **AppDelegate.swift** & **SceneDelegate.swift**: Handle app lifecycle events
- **Info.plist**: Contains app configuration including App Transport Security settings for HTTPS connections

## Bundle Identifier

`com.ghadeerfit.app`

## Notes

- The app uses WKWebView which is Apple's modern web view component
- Activity indicator shows while the page is loading
- The app supports HTTPS connections (App Transport Security is properly configured)

