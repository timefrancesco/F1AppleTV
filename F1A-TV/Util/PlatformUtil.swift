//
//  PlatformUtil.swift
//  F1A-TV
//
//  Created by Claude Code on 31.08.25.
//

import UIKit

struct PlatformUtil {
    
    static var isTV: Bool {
        #if os(tvOS)
        return true
        #else
        return false
        #endif
    }
    
    static var isIOS: Bool {
        #if os(iOS)
        return true
        #else
        return false
        #endif
    }
    
    static var isPad: Bool {
        #if os(iOS)
        return UIDevice.current.userInterfaceIdiom == .pad
        #else
        return false
        #endif
    }
    
    static var deviceTypeCode: Int {
        #if os(tvOS)
        return 12 // AppleTV
        #elseif os(iOS)
        return UIDevice.current.userInterfaceIdiom == .pad ? 11 : 10 // iPad : iPhone
        #else
        return 12
        #endif
    }
    
    static var deviceIdSuffix: String {
        #if os(tvOS)
        return "tvOS"
        #elseif os(iOS)
        return UIDevice.current.userInterfaceIdiom == .pad ? "iPadOS" : "iOS"
        #else
        return "unknown"
        #endif
    }
    
    static var physicalDeviceTypeCode: Int {
        #if os(tvOS)
        return 1002
        #elseif os(iOS)
        return UIDevice.current.userInterfaceIdiom == .pad ? 1001 : 1000
        #else
        return 1002
        #endif
    }
    
    static var userAgent: String {
        #if os(tvOS)
        return "F1TV-tvOS Darwin"
        #elseif os(iOS)
        return "F1TV-iOS Darwin"
        #else
        return "F1TV-Unknown Darwin"
        #endif
    }
    
    static var deviceNickname: String {
        #if os(tvOS)
        return "VroomTV tvOS"
        #elseif os(iOS)
        return UIDevice.current.userInterfaceIdiom == .pad ? "VroomTV iPadOS" : "VroomTV iOS"
        #else
        return "VroomTV Unknown"
        #endif
    }
}