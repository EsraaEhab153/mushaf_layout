//
//  MushafViewModel.swift
//  mushaf_layout
//
//  Created by Esraa Ehab on 15/07/2026.
//

import Foundation
import Combine

struct MushafAyah: Identifiable {
    let id: Int // رقم الآية
    let words: [AyahWord]
}

//class MushafViewModel: ObservableObject {
//    @Published var ayahs: [MushafAyah] = []
//    private let dbManager = QulDatabaseManager()
//    
//    func loadSurah(_ surahNumber: Int) {
//        let allWords = dbManager.getWordsForSurah(surahNumber)
//        print("👀 عدد الكلمات اللي تم سحبها: \(allWords.count) كلمة")
//        
//        let grouped = Dictionary(grouping: allWords, by: { $0.ayahNumber })
//        
//        self.ayahs = grouped.map { MushafAyah(id: $0.key, words: $0.value) }
//            .sorted(by: { $0.id < $1.id })
//    }
//}

class MushafViewModel: ObservableObject {
    @Published var lines: [MushafLine] = []
    private let dbManager = QulDatabaseManager()
    
    func loadPage(_ pageNumber: Int) {
        self.lines = dbManager.getPageLines(pageNumber)
    }
}
