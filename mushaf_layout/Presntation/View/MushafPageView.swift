//
//  MushafPageView.swift
//  mushaf_layout
//
//  Created by Esraa Ehab on 15/07/2026.
//

import SwiftUI

//struct MushafPageView: View {
//    @StateObject private var viewModel = MushafViewModel()
//    let pageNumber: Int
//    
//    private var pageFontName: String {
//        FontManager.registerFont(for: pageNumber)
//    }
//    
//    var body: some View {
//        ZStack {
//            Color(hex: "#F5EFE4").edgesIgnoringSafeArea(.all)
//            
//            VStack(spacing: 8) {
//                ForEach(viewModel.lines) { line in
//                    
//                    // 1. زودنا المسافة بين الكلمات لـ 4 أو 5 عشان نعوض غياب الـ Space
//                    HStack(spacing: 4) {
//                        ForEach(line.words) { word in
//                            Text(word.text)
//                                // 2. صغرنا الخط الأساسي لـ 24 بدل 28 عشان يناسب الشاشات
//                                .font(.custom(pageFontName, size: 24))
//                                .foregroundColor(Color(hex: "#1A2421"))
//                                // 3. سطرين لحل مشكلة التقطيع (...)
//                                .lineLimit(1) // إجبار النص يكون سطر واحد
//                                .minimumScaleFactor(0.5) // لو الشاشة ضاقت، صغر الخط لحد 50% بدل ما تحط نقط
//                        }
//                    }
//                    .environment(\.layoutDirection, .rightToLeft)
//                    .frame(maxWidth: .infinity, alignment: .center)
//                }
//            }
//            // 4. قللنا الهوامش يمين وشمال لـ 8 بدل 16 عشان ندي مساحة أكبر للآيات تفرد نفسها
//            .padding(.horizontal, 7)
//        }
//        .onAppear {
//            viewModel.loadPage(pageNumber)
//        }
//    }
//}

struct MushafPageView: View {
    @StateObject private var viewModel = MushafViewModel()
    let pageNumber: Int
    
    private var pageFontName: String {
        FontManager.registerFont(for: pageNumber)
    }
    
    var body: some View {
        ZStack {
            Color(hex: "#F5EFE4").edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 8) { 
                ForEach(viewModel.lines) { line in
                    
                    HStack(spacing: 0) {
                        
                        let wordsArray = Array(line.words.enumerated())
                        
                        ForEach(wordsArray, id: \.element.id) { index, word in
                            Text(word.text)
                                .font(.custom(pageFontName, size: 26)) 
                                //.foregroundColor(Color(hex: "#1A2421"))
                                .lineLimit(1)
                                .minimumScaleFactor(0.5)
                            
                            if pageNumber >= 3 && index < line.words.count - 1 {
                                        Spacer(minLength: 0)
                                    }
                                    else if pageNumber < 3 && index < line.words.count - 1 {
                                        Text(" ")
                                            .font(.custom(pageFontName, size: 26))
                                    }
                        }
                    }
                    .environment(\.layoutDirection, .rightToLeft)
                    .frame(maxWidth: .infinity)
                }
            }
            .padding(.horizontal, 16)
        }
        .onAppear {
            viewModel.loadPage(pageNumber)
        }
    }
}

extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255.0
        let g = Double((rgb >>  8) & 0xFF) / 255.0
        let b = Double((rgb >>  0) & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}
