# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

F1A-TV is an unofficial Apple TV application for Formula 1 content streaming. It's a native tvOS app built with Swift and UIKit that provides access to F1TV content through the official F1 API.

## Development Environment

This is a tvOS/iOS Xcode project that requires:
- Xcode (latest version recommended)
- Connected Apple TV device for testing
- Developer account for code signing
- tvOS 14.0+ target

## Build and Development Commands

Since this is an Xcode project, use these commands:

**Build the project:**
```bash
xcodebuild -project F1A-TV.xcodeproj -scheme F1A-TV -destination 'platform=tvOS Simulator,name=Apple TV' build
```

**Clean build:**
```bash
xcodebuild clean -project F1A-TV.xcodeproj -scheme F1A-TV
```

**Run tests (if any):**
```bash
xcodebuild test -project F1A-TV.xcodeproj -scheme F1A-TV -destination 'platform=tvOS Simulator,name=Apple TV'
```

**Development workflow:**
1. Open `F1A-TV.xcodeproj` in Xcode
2. Connect your Apple TV device
3. Select your personal team for code signing
4. Select Apple TV as run destination
5. Build and run

## Architecture

### Core Components

**MVC Pattern:**
- `Controller/Views/` - View controllers organized by functionality (Base, Page, Player, Security, Settings)
- `DataTransferObjects/` - Data models for API responses and internal data structures
- `Networking/DataManager.swift` - Singleton networking layer using Alamofire

**Key Architectural Elements:**

**Networking Layer (`DataManager`):**
- Singleton pattern for API communication
- Uses Alamofire for HTTP requests
- Handles authentication, token refresh, and error handling
- Implements RequestInterceptor for automatic token management
- FairPlay DRM certificate handling

**Authentication Flow:**
- Device registration with F1 API
- Challenge-response authentication
- Token-based authorization with automatic refresh
- Credential storage via `CredentialHelper`

**Data Persistence:**
- Core Data stack in `AppDelegate.swift` and `DatabaseController.swift`
- Key-value storage via `KeyValueRepository` for user preferences
- Model: `F1ATV.xcdatamodeld`

**Video Playback:**
- Custom `PlayerController` for video streaming
- M3U8 playlist parsing (`M3U8Parser/`)
- Multi-feed support with channel selection
- FairPlay DRM integration

### Directory Structure

- `Controller/Views/Base/` - Base classes for view controllers
- `Controller/Views/Player/` - Video player related view controllers  
- `Controller/Views/Security/` - Login and account management
- `DataTransferObjects/F1TV/` - API response models
- `DataTransferObjects/Security/` - Authentication related models
- `Networking/` - API communication layer
- `Database/` - Core Data persistence
- `Util/` - Helper classes, enums, protocols, and constants
- `Extensions/` - Swift extensions for UIKit classes

### Key Files

- `AppDelegate.swift` - App lifecycle and Core Data stack
- `DataManager.swift` - Central networking and API communication
- `ConstantsUtil.swift` - API endpoints, colors, and app constants
- `CredentialHelper.swift` - Authentication credential management
- `PlayerController.swift` - Video streaming and playback logic

### Dependencies (Swift Package Manager)

- **Alamofire** - HTTP networking
- **Kingfisher** - Image loading and caching  
- **SkeletonView** - Loading state animations
- **SPAlert** - Toast notifications (custom tvOS fork)

### API Integration

The app integrates with Formula 1's official API:
- Base URL: `https://f1tv.formula1.com`
- Authentication API: `https://api.formula1.com`
- Supports multiple API versions (V1, V2, V3)
- Multi-language support
- Stream entitlement and DRM handling

### Testing and Deployment

- Development builds require personal Apple Developer account
- Production distribution via TestFlight
- Manual device registration required for testing