//
//  EnglishLogic.swift
//  VirtualBrailleKeyboard
//
//  Created by 조형준 on 8/18/25.
//

import Foundation

var isCapital: Bool = false
var isCapslock: Bool = false
public func insertEnglish(buttonStatus: [Bool]) {
    guard let word: Int = BrailleMapping.englishMapping(for: buttonStatus) else { return }
    
    if (word == 0x0040) {
        if (isCapital) { isCapslock = true }
        else { isCapital = true }
    } else if (word == 0x0020) {
        isCapslock = false
        isCapital = false
        postKeyboardEvent(.space)
    } else {
        if (isCapital || isCapslock) {
            postKeyboardEvent(.insert, text: String(UnicodeScalar(word - 32)!))
            isCapital = false
        } else {
            postKeyboardEvent(.insert, text: String(UnicodeScalar(word)!))
        }
    }
}
