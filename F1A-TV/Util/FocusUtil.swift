//
//  FocusUtil.swift
//  F1A-TV
//
//  Created by Claude Code on 31.08.25.
//

import UIKit

extension UIView {
    func platformDidUpdateFocus() {
        #if os(tvOS)
        // Focus handling is automatic on tvOS
        #else
        // On iOS, we can simulate focus behavior with selection states
        if let cell = self as? UICollectionViewCell {
            cell.isSelected = true
        } else if let cell = self as? UITableViewCell {
            cell.isSelected = true
        }
        #endif
    }
}

extension UICollectionView {
    func platformDidUpdateFocus(in context: Any, with coordinator: Any) {
        #if os(tvOS)
        // Handle tvOS focus updates
        if let focusContext = context as? UICollectionViewFocusUpdateContext {
            if let nextIndexPath = focusContext.nextFocusedIndexPath {
                self.selectItem(at: nextIndexPath, animated: true, scrollPosition: .centeredVertically)
            }
        }
        #endif
    }
}

extension UITableView {
    func platformDidUpdateFocus(in context: Any, with coordinator: Any) {
        #if os(tvOS)
        // Handle tvOS focus updates  
        if let focusContext = context as? UITableViewFocusUpdateContext {
            if let nextIndexPath = focusContext.nextFocusedIndexPath {
                self.selectRow(at: nextIndexPath, animated: true, scrollPosition: .none)
            }
        }
        #endif
    }
}