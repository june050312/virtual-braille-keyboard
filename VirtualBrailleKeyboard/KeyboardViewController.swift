//
//  KeyboardViewController.swift
//  VirtualBrailleKeyboard
//
//  Created by 조형준 on 8/11/25.
//

import UIKit
import SwiftUI

class KeyboardViewController: UIInputViewController {

    @IBOutlet var nextKeyboardButton: UIButton!
    private let keyboardView = KeyboardView()
    private var keyboardEventToken: NSObjectProtocol?
    
    override func updateViewConstraints() {
        super.updateViewConstraints()
        
        // Add custom view sizing constraints here
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Perform custom UI setup here
        self.nextKeyboardButton = UIButton(type: .system)
        
        self.nextKeyboardButton.setTitle(NSLocalizedString("Next Keyboard", comment: "Title for 'Next Keyboard' button"), for: [])
        self.nextKeyboardButton.sizeToFit()
        self.nextKeyboardButton.translatesAutoresizingMaskIntoConstraints = false
        
        self.nextKeyboardButton.addTarget(self, action: #selector(handleInputModeList(from:with:)), for: .allTouchEvents)
        
        self.view.addSubview(self.nextKeyboardButton)
        
        self.nextKeyboardButton.leftAnchor.constraint(equalTo: self.view.leftAnchor).isActive = true
        self.nextKeyboardButton.bottomAnchor.constraint(equalTo: self.view.bottomAnchor).isActive = true
        
        view.addKeyboardSubview(UIHostingController(rootView: keyboardView).view)
        keyboardEventToken = NotificationCenter.default.addObserver(
            forName: .keyboardEvent,
            object: nil,
            queue: .main
        ) { [weak self] n in
            guard let self = self else { return }
            guard let raw = n.userInfo?[KeyboardUserInfoKey.type] as? String,
                  let type = KeyboardEventType(rawValue: raw) else { return }

            switch type {
            case .insert:
                if let text = n.userInfo?[KeyboardUserInfoKey.text] as? String {
                    self.textDocumentProxy.insertText(text)
                }
            case .backspace:
                self.textDocumentProxy.deleteBackward()
                
            case .space:
                self.textDocumentProxy.insertText(" ")

            case .newline:
                self.textDocumentProxy.insertText("\n")

            case .nextKeyboard:
                self.advanceToNextInputMode()
            }
        }
    }
    
    deinit {
        if let token = keyboardEventToken {
            NotificationCenter.default.removeObserver(token)
        }
    }
    
    override func viewWillLayoutSubviews() {
        self.nextKeyboardButton.isHidden = !self.needsInputModeSwitchKey
        super.viewWillLayoutSubviews()
    }
    
    override func textWillChange(_ textInput: UITextInput?) {
        // The app is about to change the document's contents. Perform any preparation here.
    }
    
    override func textDidChange(_ textInput: UITextInput?) {
        // The app has just changed the document's contents, the document context has been updated.
        
        var textColor: UIColor
        let proxy = self.textDocumentProxy
        if proxy.keyboardAppearance == UIKeyboardAppearance.dark {
            textColor = UIColor.white
        } else {
            textColor = UIColor.black
        }
        self.nextKeyboardButton.setTitleColor(textColor, for: [])
    }

}

extension UIView {
    func addKeyboardSubview(_ subview: UIView) {
        subview.translatesAutoresizingMaskIntoConstraints = false
        addSubview(subview)
        NSLayoutConstraint.activate([
            subview.leftAnchor.constraint(equalTo: leftAnchor),
            subview.rightAnchor.constraint(equalTo: rightAnchor),
            subview.topAnchor.constraint(equalTo: topAnchor),
            subview.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}

extension Notification.Name {
    static let keyboardEvent = Notification.Name("KeyboardEvent")
}

enum KeyboardEventType: String {
    case insert         // 문자 입력
    case backspace      // 한 글자 삭제
    case space          // 공백
    case newline        // 개행 "\n"
    case nextKeyboard   // 다음 키보드로 전환
}

// userInfo 키
enum KeyboardUserInfoKey {
    static let type = "type"    // String(rawValue of KeyboardEventType)
    static let text = "text"    // String (insert일 때만 사용)
}

func postKeyboardEvent(_ type: KeyboardEventType, text: String? = nil) {
    var info: [AnyHashable: Any] = [KeyboardUserInfoKey.type: type.rawValue]
    if let t = text { info[KeyboardUserInfoKey.text] = t }
    NotificationCenter.default.post(name: .keyboardEvent, object: nil, userInfo: info)
}
