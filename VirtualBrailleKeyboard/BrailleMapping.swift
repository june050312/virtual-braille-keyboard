//
//  BrailleMapping.swift
//  VirtualBrailleKeyboard
//
//  Created by 조형준 on 8/14/25.
//

import Foundation

let korean: [[Bool]: Int] = [
    // 자음
    [false, false, false, true, false, false]: 0x1100, // ㄱ
    [true, false, false, true, false, false]: 0x1102, // ㄴ
    [false, true, false, true, false, false]: 0x1103, // ㄷ
    [false, false, false, false, true, false]: 0x1105, // ㄹ
    [true, false, false, false, true, false]: 0x1106, // ㅁ
    [false, false, false, true, true, false]: 0x1107, // ㅂ
    [false, false, false, false, false, true]: 0x1109, // ㅅ
    // ㅇ
    [false, false, false, true, false, true]: 0x110C, // ㅈ
    [false, false, false, false, true, true]: 0x110E, // ㅊ
    [true, true, false, true, false, false]: 0x110F, // ㅋ
    [true, true, false, false, true, false]: 0x1110, // ㅌ
    [true, false, false, true, true, false]: 0x1111, // ㅍ
    [false, true, false, true, true, false]: 0x1112, // ㅎ
    
    // 모음
    [true, true, false, false, false, true]: 0x1161, // ㅏ
    [false, false, true, true, true, false]: 0x1163, // ㅑ
    [false, true, true, true, false, false]: 0x1165, // ㅓ
    [true, false, false, false, true, true]: 0x1167, // ㅕ
    [true, false, true, false, false, true]: 0x1169, // ㅗ
    [false, false, true, true, false, true]: 0x116D, // ㅛ
    [true, false, true, true, false, false]: 0x116E, // ㅜ
    [true, false, false, true, false, true]: 0x1172, // ㅠ
    [false, true, false, true, false, true]: 0x1173, // ㅡ
    [true, false, true, false, true, false]: 0x1175, // ㅣ
    [true, true, true, false, true, false]: 0x1162, // ㅐ
    // ㅒ
    [true, false, true, true, true, false]: 0x1166, // ㅔ
    [false, false, true, true, false, false]: 0x1168, // ㅖ
    [true, true, true, false, false, true]: 0x116A, // ㅘ
    // ㅙ
    [true, false, true, true, true, true]: 0x116C, // ㅚ
    [true, true, true, true, false, false]: 0x116F, // ㅝ
    // ㅞ
    // ㅟ
    [false, true, false, true, true, true]: 0x1174,  // ㅢ
    
    // 받침
    [true, false, false, false, false, false]: 0x11A8, // ㄱ
    [false, true, false, false, true, false]: 0x11AB, // ㄴ
    [false, false, true, false, true, false]: 0x11AE, // ㄷ
    [false, true, false, false, false, false]: 0x11AF, // ㄹ
    [false, true, false, false, false, true]: 0x11B7, // ㅁ
    [true, true, false, false, false, false]: 0x11B8, // ㅂ
    [false, false, true, false, false, false]: 0x11BA, // ㅅ
    [false, true, true, false, true, true]: 0x11BC, // ㅇ
    [true, false, true, false, false, false]: 0x11BD, // ㅈ
    [false, true, true, false, false, false]: 0x11BE, // ㅊ
    [false, true, true, false, true, false]: 0x11BF, // ㅋ
    [false, true, true, false, false, true]: 0x11C0, // ㅌ
    [false, true, false, false, true, true]: 0x11C1, // ㅍ
    [false, false, true, false, true, true]: 0x11C2,  // ㅎ
    
    // 공백
    [false, false, false, false, false, false]: 0x0020,
    
    // 수표
    [false, false, true, true, true, true]: 0x0023, // #
]

let english: [[Bool]: Int] = [
    // a–j (dots 1~4)
    [true, false, false, false, false, false]: 0x0061, // a
    [true, true, false, false, false, false]: 0x0062, // b
    [true, false, false, true, false, false]: 0x0063, // c
    [true, false, false, true, true, false]: 0x0064, // d
    [true, false, false, false, true, false]: 0x0065, // e
    [true, true, false, true, false, false]: 0x0066, // f
    [true, true, false, true, true, false]: 0x0067, // g
    [true, true, false, false, true, false]: 0x0068, // h
    [false, true, false, true, false, false]: 0x0069, // i
    [false, true, false, true, true, false]: 0x006A, // j

    // k–t (add dot3)
    [true, false, true, false, false, false]: 0x006B, // k
    [true, true, true, false, false, false]: 0x006C, // l
    [true, false, true, true, false, false]: 0x006D, // m
    [true, false, true, true, true, false]: 0x006E, // n
    [true, false, true, false, true, false]: 0x006F, // o
    [true, true, true, true, false, false]: 0x0070, // p
    [true, true, true, true, true, false]: 0x0071, // q
    [true, true, true, false, true, false]: 0x0072, // r
    [false, true, true, true, false, false]: 0x0073, // s
    [false, true, true, true, true, false]: 0x0074, // t

    // u–z (add dot6, except w)
    [true, false, true, false, false, true]: 0x0075, // u
    [true, true, true, false, false, true]: 0x0076, // v
    [false, true, false, true, true, true]: 0x0077, // w
    [true, false, true, true, false, true]: 0x0078, // x
    [true, false, true, true, true, true]: 0x0079, // y
    [true, false, true, false, true, true]: 0x007A, // z
    
    // 대문자 표현
    [false, false, false, false, false, true]: 0x0040, //@
    
    // 공백
    [false, false, false, false, false, false]: 0x0020,
    
    // 수표
    [false, false, true, true, true, true]: 0x0023 // #
]


let number: [[Bool]: Int] = [
    // 1–9, 0 (dots same as a–j)
    [true, false, false, false, false, false]: 0x0031, // 1
    [true, true, false, false, false, false]: 0x0032, // 2
    [true, false, false, true, false, false]: 0x0033, // 3
    [true, false, false, true, true, false]: 0x0034, // 4
    [true, false, false, false, true, false]: 0x0035, // 5
    [true, true, false, true, false, false]: 0x0036, // 6
    [true, true, false, true, true, false]: 0x0037, // 7
    [true, true, false, false, true, false]: 0x0038, // 8
    [false, true, false, true, false, false]: 0x0039, // 9
    [false, true, false, true, true, false]: 0x0030, // 0
    
    // 공백
    [false, false, false, false, false, false]: 0x0020
]

let symbol: [[Bool]: Int] = [
    [false, true, false, false, true, true]: 0x002E, // .
    [false, true, true, false, false, true]: 0x003F, // ?
    [false, true, true, false, true, false]: 0x0021, // !
    [false, false, false, false, true, false]: 0x002C, // ,
    [false, false, true, false, false, true]: 0x002D, // -
    // ~
    // *
    // "
    // '
    // :
    // ;
    // ...
    
    // 공백
    [false, false, false, false, false, false]: 0x0020,
    
    // 수표
    [false, false, true, true, true, true]: 0x0023
]

public enum BrailleMapping {
    static public func koreanMapping(for pattern: [Bool]) -> Int? {
        korean[pattern]
    }
    
    static public func englishMapping(for pattern: [Bool]) -> Int? {
        english[pattern]
    }
    
    static public func numberMapping(for pattern: [Bool]) -> Int? {
        english[pattern]
    }
    
    static public func symbolMapping(for pattern: [Bool]) -> Int? {
        symbol[pattern]
    }
}
