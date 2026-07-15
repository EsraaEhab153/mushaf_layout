//
//  FontManager.swift
//  mushaf_layout
//
//  Created by Esraa Ehab on 15/07/2026.
//

import SwiftUI
import CoreText

struct FontManager {
    static func registerFont(for page: Int) -> String {
        let fileName = "p\(page)"
        
        let expectedFontName = String(format: "QCF4%03d_COLOR", page)
        
        if UIFont(name: expectedFontName, size: 10) != nil {
            return expectedFontName 
        }
        
        guard let fontURL = Bundle.main.url(forResource: fileName, withExtension: "ttf"),
              let fontDataProvider = CGDataProvider(url: fontURL as CFURL),
              let font = CGFont(fontDataProvider) else {
            print("❌ file not found: \(fileName).ttf")
            return expectedFontName
        }
        
        let actualFontName = (font.postScriptName as String?) ?? expectedFontName
        
        var error: Unmanaged<CFError>?
        if !CTFontManagerRegisterGraphicsFont(font, &error) {
            let errorDescription = error?.takeRetainedValue().localizedDescription ?? ""
            if !errorDescription.contains("305") {
                print("❌ faild register : \(errorDescription)")
            }
        }
        
        return actualFontName
    }
}
