//
//  RightSideButtons.swift
//  VirtualBrailleKeyboard
//
//  Created by 조형준 on 8/13/25.
//

import SwiftUI

struct RightButtons: View {
    var buttonStatus: [Bool]
    var buttonReset: () -> Void
    var translateBraille: () -> Int
    var lang: String
    
    @State private var isNumber: Bool = false
    @State private var isEnglish: Bool = false
    func onTapBackspace() {
        prevWord = 0
        postKeyboardEvent(.backspace)
    }
    func onTapEnter() {
        let word: Int = translateBraille()
        
        if (isNumber) { insertNumber(buttonStatus: buttonStatus) }
        else if (isEnglish) { insertEnglish(buttonStatus: buttonStatus) }
        else {
            if (word == 0x0023) { isNumber = true }
            // 이전 단어가 중성이 아니고 받침 ㄱ/ㄴ/ㄹ/ㅂ/ㅅ이 아니고 ㅎ일 경우
            else if (!(0x1161...0x1175).contains(prevWord)
                     && ![0x11A8, 0x11AB, 0x11AF, 0x11B8, 0x11BA].contains(prevWord)
                     && word == 0x11C2) { isEnglish = true }
            else if (lang == "kor") { insertKorean(word: word) }
            else if (lang == "sym") { postKeyboardEvent(.insert, text: String(UnicodeScalar(word)!)) }
            else { print("error") }
        }
        
        if (word == 0x0020) { isNumber = false }
        else if (word == 0x11C1) { isEnglish = false }
        print(UnicodeScalar(prevWord)!)
        buttonReset()
    }
    
    var body: some View {
        VStack {
//            backspace
            RectButton(onTap: { onTapBackspace() }, text: "백스페이스")
                .frame(maxWidth: .infinity)
                .frame(height: 48)
            
//            enter
            RectButton(onTap: { onTapEnter() }, text: "엔터")
                .frame(maxWidth: .infinity)
                .frame(maxHeight: .infinity)
        }
    }
}
