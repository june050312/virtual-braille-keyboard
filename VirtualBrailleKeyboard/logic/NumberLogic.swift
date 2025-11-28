//
//  NumberLogic.swift
//  VirtualBrailleKeyboard
//
//  Created by 조형준 on 8/18/25.
//

import Foundation

public func insertNumber(buttonStatus: [Bool]) {
    guard let word: Int = BrailleMapping.numberMapping(for: buttonStatus) else { return }
    postKeyboardEvent(.insert, text: String(UnicodeScalar(word)!))
}
