//
//  DotButton.swift
//  VirtualBrailleKeyboard
//
//  Created by 조형준 on 8/11/25.
//

import SwiftUI

struct DotButton: View {
    @Binding var isOn: Bool
    let index: Int

    var body: some View {
        Button {
            isOn.toggle()
        } label: {
            Circle()
                .fill(isOn ? Color.gray : Color.white)
                .shadow(radius: 0, y: isOn ? 0 : 2)
                .frame(width: 48, height: 48)
        }
        .buttonStyle(.plain)
    }
}
