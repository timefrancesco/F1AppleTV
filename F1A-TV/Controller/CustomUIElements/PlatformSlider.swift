//
//  PlatformSlider.swift
//  F1A-TV
//
//  Created by Claude Code on 31.08.25.
//

import UIKit

class PlatformSlider: UIControl {
    
    private var activeSlider: UIControl?
    
    var value: Float {
        get {
            #if os(tvOS)
            return (activeSlider as? TvOSSlider)?.value ?? 0
            #else
            return (activeSlider as? UISlider)?.value ?? 0
            #endif
        }
        set {
            #if os(tvOS)
            (activeSlider as? TvOSSlider)?.value = newValue
            #else
            (activeSlider as? UISlider)?.value = newValue
            #endif
        }
    }
    
    var minimumValue: Float {
        get {
            #if os(tvOS)
            return (activeSlider as? TvOSSlider)?.minimumValue ?? 0
            #else
            return (activeSlider as? UISlider)?.minimumValue ?? 0
            #endif
        }
        set {
            #if os(tvOS)
            (activeSlider as? TvOSSlider)?.minimumValue = newValue
            #else
            (activeSlider as? UISlider)?.minimumValue = newValue
            #endif
        }
    }
    
    var maximumValue: Float {
        get {
            #if os(tvOS)
            return (activeSlider as? TvOSSlider)?.maximumValue ?? 1
            #else
            return (activeSlider as? UISlider)?.maximumValue ?? 1
            #endif
        }
        set {
            #if os(tvOS)
            (activeSlider as? TvOSSlider)?.maximumValue = newValue
            #else
            (activeSlider as? UISlider)?.maximumValue = newValue
            #endif
        }
    }
    
    #if os(tvOS)
    var stepValue: Float {
        get {
            return (activeSlider as? TvOSSlider)?.stepValue ?? 0.1
        }
        set {
            (activeSlider as? TvOSSlider)?.stepValue = newValue
        }
    }
    
    var minimumTrackTintColor: UIColor? {
        get {
            return (activeSlider as? TvOSSlider)?.minimumTrackTintColor
        }
        set {
            (activeSlider as? TvOSSlider)?.minimumTrackTintColor = newValue
        }
    }
    
    var expectedLayoutWidth: CGFloat {
        get {
            return (activeSlider as? TvOSSlider)?.expectedLayoutWidth ?? 0
        }
        set {
            (activeSlider as? TvOSSlider)?.expectedLayoutWidth = newValue
        }
    }
    #else
    var minimumTrackTintColor: UIColor? {
        get {
            return (activeSlider as? UISlider)?.minimumTrackTintColor
        }
        set {
            (activeSlider as? UISlider)?.minimumTrackTintColor = newValue
        }
    }
    #endif
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupSlider()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupSlider()
    }
    
    private func setupSlider() {
        #if os(tvOS)
        let tvSlider = TvOSSlider()
        activeSlider = tvSlider
        addSubview(tvSlider)
        tvSlider.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tvSlider.leadingAnchor.constraint(equalTo: leadingAnchor),
            tvSlider.trailingAnchor.constraint(equalTo: trailingAnchor),
            tvSlider.topAnchor.constraint(equalTo: topAnchor),
            tvSlider.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        #else
        let iosSlider = UISlider()
        activeSlider = iosSlider
        addSubview(iosSlider)
        iosSlider.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            iosSlider.leadingAnchor.constraint(equalTo: leadingAnchor),
            iosSlider.trailingAnchor.constraint(equalTo: trailingAnchor),
            iosSlider.centerYAnchor.constraint(equalTo: centerYAnchor),
            iosSlider.heightAnchor.constraint(equalToConstant: 30)
        ])
        #endif
    }
    
    override func addTarget(_ target: Any?, action: Selector, for controlEvents: UIControl.Event) {
        activeSlider?.addTarget(target, action: action, for: controlEvents)
    }
    
    override func removeTarget(_ target: Any?, action: Selector?, for controlEvents: UIControl.Event) {
        activeSlider?.removeTarget(target, action: action, for: controlEvents)
    }
}