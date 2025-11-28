//
//  KeyboardView.swift
//  VirtualBrailleKeyboardApp
//
//  Created by 조형준 on 8/11/25.
//

import SwiftUI

struct KeyboardView: View {
    @State private var buttonStatus = Array(repeating: false, count: 6)
    @State private var langIndex = 0
    let lang = ["kor", "sym"]
    func buttonReset() {
        buttonStatus = Array(repeating: false, count: 6)
    }
    func translateBraille() -> Int {
        if (lang[langIndex] == "kor") {
            return BrailleMapping.koreanMapping(for: buttonStatus) ?? 0
        } else if (lang[langIndex] == "sym") {
            return BrailleMapping.symbolMapping(for: buttonStatus) ?? 0
        } else {
            return 0
        }
    }

    var body: some View {
        ZStack {
            Color(UIColor.systemGray4)
            
            HStack {
                LeftButtons(buttonReset: buttonReset, langIndex: $langIndex)
                
                VStack {
                    ForEach(0..<3) { row in
                        HStack {
                            ForEach(0..<2) { col in
                                let index = (col * 3) + row
                                DotButton(
                                    isOn: $buttonStatus[index],
                                    index: index
                                )
                            }
                        }
                    }
                }
                .padding([.leading, .trailing], 8)
                
                RightButtons(buttonStatus: buttonStatus, buttonReset: buttonReset, translateBraille: translateBraille, lang: lang[langIndex])
            }
            .padding(4)
        }
    }
}
