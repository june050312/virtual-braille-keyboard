//
//  HangulLogic.swift
//  VirtualBrailleKeyboard
//
//  Created by 조형준 on 8/14/25.
//

import Foundation

let initialOrder: [Int] = [
    0x1100, // ㄱ
    0x1101, // ㄲ
    0x1102, // ㄴ
    0x1103, // ㄷ
    0x1104, // ㄸ
    0x1105, // ㄹ
    0x1106, // ㅁ
    0x1107, // ㅂ
    0x1108, // ㅃ
    0x1109, // ㅅ
    0x110A, // ㅆ
    0x110B, // ㅇ
    0x110C, // ㅈ
    0x110D, // ㅉ
    0x110E, // ㅊ
    0x110F, // ㅋ
    0x1110, // ㅌ
    0x1111, // ㅍ
    0x1112  // ㅎ
]

let medialOrder: [Int] = [
    0x1161, // ㅏ
    0x1162, // ㅐ
    0x1163, // ㅑ
    0x1164, // ㅒ
    0x1165, // ㅓ
    0x1166, // ㅔ
    0x1167, // ㅕ
    0x1168, // ㅖ
    0x1169, // ㅗ
    0x116A, // ㅘ
    0x116B, // ㅙ
    0x116C, // ㅚ
    0x116D, // ㅛ
    0x116E, // ㅜ
    0x116F, // ㅝ
    0x1170, // ㅞ
    0x1171, // ㅟ
    0x1172, // ㅠ
    0x1173, // ㅡ
    0x1174, // ㅢ
    0x1175  // ㅣ
]

let finalOrder: [Int] = [
    0,       // (no final)
    0x11A8,  // ㄱ
    0x11A9,  // ㄲ
    0x11AA,  // ㄳ
    0x11AB,  // ㄴ
    0x11AC,  // ㄵ
    0x11AD,  // ㄶ
    0x11AE,  // ㄷ
    0x11AF,  // ㄹ
    0x11B0,  // ㄺ
    0x11B1,  // ㄻ
    0x11B2,  // ㄼ
    0x11B3,  // ㄽ
    0x11B4,  // ㄾ
    0x11B5,  // ㄿ
    0x11B6,  // ㅀ
    0x11B7,  // ㅁ
    0x11B8,  // ㅂ
    0x11B9,  // ㅄ
    0x11BA,  // ㅅ
    0x11BB,  // ㅆ
    0x11BC,  // ㅇ
    0x11BD,  // ㅈ
    0x11BE,  // ㅊ
    0x11BF,  // ㅋ
    0x11C0,  // ㅌ
    0x11C1,  // ㅍ
    0x11C2   // ㅎ
]

struct doubleFinalElements: Hashable {
    let first: Int
    let second: Int
}

let doubleFinalMapping: [ doubleFinalElements: Int ] = [
    // ㄱ + ㄱ/ㅅ = ㄲ/ㄳ
    doubleFinalElements(first: 0x11A8, second: 0x11A8): 0x11A9,
    doubleFinalElements(first: 0x11A8, second: 0x11BA): 0x11AA,

    // ㄴ + ㅈ/ㅎ = ㄵ/ㄶ
    doubleFinalElements(first: 0x11AB, second: 0x11BD): 0x11AC,
    doubleFinalElements(first: 0x11AB, second: 0x11C2): 0x11AD,

    // ㄹ + ㄱ/ㅁ/ㅂ/ㅅ/ㅌ/ㅍ/ㅎ = ㄺ/ㄻ/ㄼ/ㄽ/ㄾ/ㄿ/ㅀ
    doubleFinalElements(first: 0x11AF, second: 0x11A8): 0x11B0,
    doubleFinalElements(first: 0x11AF, second: 0x11B7): 0x11B1,
    doubleFinalElements(first: 0x11AF, second: 0x11B8): 0x11B2,
    doubleFinalElements(first: 0x11AF, second: 0x11BA): 0x11B3,
    doubleFinalElements(first: 0x11AF, second: 0x11C0): 0x11B4,
    doubleFinalElements(first: 0x11AF, second: 0x11C1): 0x11B5,
    doubleFinalElements(first: 0x11AF, second: 0x11C2): 0x11B6,

    // ㅂ + ㅅ = ㅄ
    doubleFinalElements(first: 0x11B8, second: 0x11BA): 0x11B9,
    
    // ㅅ + ㅅ = ㅆ
    doubleFinalElements(first: 0x11BA, second: 0x11BA): 0x11BB
]

public func combineKorean(initial: Int = 0, medial: Int = 0, final: Int? = 0) -> String {
    let initialIndex = initialOrder.firstIndex(of: initial) ?? 0
    let medialIndex = medialOrder.firstIndex(of: medial) ?? 0
    let finalIndex = finalOrder.firstIndex(of: final ?? 0) ?? 0
    
    var raw: Int = 44032
    raw += initialIndex * 588
    raw += medialIndex * 28
    raw += finalIndex
    
    if let scalar = UnicodeScalar(raw) {
        let letter = String(scalar)
        return letter
    } else {
        return ""
    }
}

func apartKorean(word: String) -> [Int] {
    let scalar = word.unicodeScalars.first!.value
    let offset = Int(scalar) - 44032
    let initial = 0x1100 + offset / (21 * 28)
    let medial = 0x1161 + (offset % (21 * 28)) / 28
    let final = offset % 28
    
    return [initial, medial, final]
}

var prevWord: Int = 0
var letter: String = ""
public func insertKorean(word: Int) {
    var needChange = true
    
    switch word {
    // 초성
    case 0x1100...0x1112:
        if (word == 0x1109 && [0x1100, 0x1103, 0x1107, 0x1109, 0x110C].contains(prevWord)) {
            prevWord += 1
            postKeyboardEvent(.backspace)
            postKeyboardEvent(.insert, text: String(UnicodeScalar(prevWord)!))
            needChange = false
        } else {
            postKeyboardEvent(.insert, text: String(UnicodeScalar(word)!))
        }
    // 중성
    case 0x1161...0x1175:
        if ((0x1100...0x1112).contains(prevWord)) {
            letter = combineKorean(initial: prevWord, medial: word)
            postKeyboardEvent(.backspace)
        } else if ([0x1163, 0x116A, 0x116F, 0x116E].contains(prevWord) && word == 0x1162) {
            let part = apartKorean(word: letter)
            if (prevWord == 0x116E) { letter = combineKorean(initial: part[0], medial: 0x1171) }
            else { letter = combineKorean(initial: part[0], medial: prevWord + 1) }
            postKeyboardEvent(.backspace)
        }
        else {
            letter = combineKorean(initial: 0x110B, medial: word)
        }
        postKeyboardEvent(.insert, text: letter)
    // 종성
    case 0x11A8...0x11C2:
        // 이전 단어가 중성일 경우
        if ((0x1161...0x1175).contains(prevWord)) {
            let part = apartKorean(word: letter)
            letter = combineKorean(initial: part[0], medial: part[1], final: word)
            postKeyboardEvent(.backspace)
            postKeyboardEvent(.insert, text: letter)
            // 이전 단어가 ㄱ/ㄴ/ㄹ/ㅂ/ㅅ 가 아닐 경우
            if (![0x11A8, 0x11AB, 0x11AF, 0x11B8, 0x11BA].contains(word)) {
                prevWord = 0
                needChange = false
            }
        // 이전 단어가 ㄱ/ㄴ/ㄹ/ㅂ/ㅅ 일 경우
        } else if ([0x11A8, 0x11AB, 0x11AF, 0x11B8, 0x11BA].contains(prevWord)) {
            let part = apartKorean(word: letter)
            let currentFinal = finalOrder[part[2]]

            if let merged = doubleFinalMapping[doubleFinalElements(first: currentFinal, second: word)] {
                letter = combineKorean(initial: part[0], medial: part[1], final: merged)
                postKeyboardEvent(.backspace)
                postKeyboardEvent(.insert, text: letter)
                prevWord = 0
                needChange = false
            }
        } else {
            print("종성은 중성 또는 가능한 종성 뒤에만 입력할 수 있습니다.")
        }
    // 공백
    case 0x0020:
        postKeyboardEvent(.space)
    default:
        print("잘못된 점자입니다.")
        needChange = false
    }
    
    needChange ? prevWord = word : nil
}
