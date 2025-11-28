//
//  RectButton.swift
//  VirtualBrailleKeyboard
//
//  Created by 조형준 on 8/13/25.
//

import SwiftUI

struct RectButton: View {
    var onTap: () -> Void
    var text: String
    
    var body: some View {
        Button {
            onTap()
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(UIColor.systemGray2))
                    .shadow(radius: 0, y: 2)
                
                Text(text)
                    .foregroundColor(.black)
            }
        }
    }
}
