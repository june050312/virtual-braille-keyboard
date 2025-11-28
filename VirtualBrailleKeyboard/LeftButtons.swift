//
//  LeftButton.swift
//  VirtualBrailleKeyboard
//
//  Created by 조형준 on 8/13/25.
//

import SwiftUI

struct LeftButtons: View {
    @State var lang = ["한", "특"]
    var buttonReset: () -> Void
    @Binding var langIndex: Int
    func langChange() {
        if (langIndex < 1) { langIndex += 1 }
        else { langIndex = 0 }
    }
    
    var body: some View {
        HStack {
            // 초기화
            RectButton(onTap: buttonReset, text: "초기화")
                .frame(width: 48)
                .frame(maxHeight: .infinity)
            VStack {
                // 다음입력
                RectButton(onTap: { prevWord = 0 }, text: "다음입력")
                    .frame(maxWidth: .infinity)
                    .frame(maxHeight: .infinity)
                // 입력 문자 변경
                RectButton(onTap: { langChange() }, text: lang[langIndex])
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
            }
        }
    }
}
