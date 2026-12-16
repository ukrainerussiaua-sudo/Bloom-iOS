//
//  ToolbarContent+GlassCompat.swift
//  Bloom
//

import SwiftUI

extension ToolbarContent {
    /// Hides the shared glass backdrop of a toolbar item on iOS 26; a no-op before that.
    @ToolbarContentBuilder
    func bloomSharedBackgroundHidden() -> some ToolbarContent {
        if #available(iOS 26.0, *) {
            sharedBackgroundVisibility(.hidden)
        } else {
            self
        }
    }
}
