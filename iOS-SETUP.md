# iOS Setup Instructions

## Manual Steps Required in Xcode

To complete the iOS support for this project, you need to make these changes in Xcode:

### 1. Add iOS Target Support

1. Open `F1A-TV.xcodeproj` in Xcode
2. Select the project in the navigator
3. Select the `F1A-TV` target  
4. In **General** tab:
   - Change **Supported Destinations** to include both tvOS and iOS
   - Or change **Deployment Target** to support iOS 14.0+
5. In **Build Settings** tab:
   - Find `TARGETED_DEVICE_FAMILY`
   - Change from `3` to `1,2,3` (iPhone, iPad, Apple TV)
   - Add `IPHONEOS_DEPLOYMENT_TARGET = 14.0`

### 2. Package Dependencies

The following packages need iOS support verification:
- **Alamofire**: ✅ Supports iOS
- **Kingfisher**: ✅ Supports iOS  
- **SkeletonView**: ✅ Supports iOS
- **SPAlert**: ⚠️ Currently using tvOS branch - may need iOS compatible version

### 3. Build Configuration

After making the above changes, you can build for:

**tvOS:**
```bash
xcodebuild -project F1A-TV.xcodeproj -scheme F1A-TV -destination 'platform=tvOS Simulator,name=Apple TV' build
```

**iOS (iPad):**
```bash
xcodebuild -project F1A-TV.xcodeproj -scheme F1A-TV -destination 'platform=iOS Simulator,name=iPad Pro 13-inch (M4)' build
```

### 4. Code Changes Already Made

The following adaptations have been implemented:

- ✅ Platform detection utility (`PlatformUtil.swift`)
- ✅ Cross-platform slider component (`PlatformSlider.swift`) 
- ✅ Focus handling wrapped in `#if os(tvOS)` directives
- ✅ iOS-specific gesture recognizers for touch interaction
- ✅ Device registration adapted for iPad/iPhone
- ✅ Info.plist updated with iPad orientation support
- ✅ iOS storyboard created (`Main-iOS.storyboard`)

### 5. Testing

Once the target is configured:
1. Test on Apple TV Simulator (existing functionality)
2. Test on iPad Simulator (new functionality)
3. Verify video playback works on both platforms
4. Test authentication flow on both platforms

### 6. Known Limitations

- Some UI components may need size adjustments for iPad
- Focus behavior on tvOS vs touch behavior on iOS may feel different
- SPAlert tvOS dependency may need replacement for iOS