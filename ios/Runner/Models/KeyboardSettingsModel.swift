//
//  KeyboardSettingsModel.swift
//  Runner
//
//  Created by Thien Tran-Quan on 24/9/25.
//

import Foundation

struct KeyboardSettingsModel: Codable {
    var isEmojiEnabled: Bool = true
    var isDoubleTapSpaceEnabled: Bool = true
    var isAutoCapitalizationEnabled: Bool = true
}
