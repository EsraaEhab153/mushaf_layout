//
//  QulDatabaseManager.swift
//  mushaf_layout
//
//  Created by Esraa Ehab on 15/07/2026.
//

import Foundation
import SQLite

//class QulDatabaseManager {
//    private var db: Connection?
//    
//    init() {
//            do {
//                if let path = Bundle.main.path(forResource: "qpc-v4", ofType: "db") {
//                    db = try Connection(path, readonly: true)
//                    print("✅ تم الاتصال بقاعدة البيانات بنجاح!")
//                } else {
//                    print("❌ لم يتم العثور على ملف الداتابيز في مسار التطبيق!")
//                }
//            } catch {
//                print("❌ فشل الاتصال بقاعدة البيانات: \(error)")
//            }
//        }
//    
//    func getWordsForSurah(_ surah: Int) -> [AyahWord] {
//            guard let db = db else { return [] }
//            var words: [AyahWord] = []
//            
//            let wordsTable = Table("words")
//            let surahCol = Expression<Int>("surah")
//            let ayahCol = Expression<Int>("ayah")
//            let wordCol = Expression<Int>("word")
//            let textCol = Expression<String>("text")
//            
//            do {
//                // فلترة بالسورة، وترتيب بالآية ثم ترتيب الكلمة
//                let query = wordsTable.filter(surahCol == surah).order(ayahCol, wordCol)
//                for row in try db.prepare(query) {
//                    let word = AyahWord(
//                        text: row[textCol],
//                        surahNumber: row[surahCol],
//                        ayahNumber: row[ayahCol],
//                        wordIndex: row[wordCol]
//                    )
//                    words.append(word)
//                }
//            } catch {
//                print("❌ خطأ في قراءة البيانات: \(error)")
//            }
//            
//            return words
//        }
//    }

struct MushafLine: Identifiable {
    let id: Int // line_number
    let words: [AyahWord]
}

class QulDatabaseManager {
    private var wordsDb: Connection?
    private var layoutDb: Connection?
    
    init() {
        do {
            if let wordsPath = Bundle.main.path(forResource: "qpc-v4", ofType: "db") {
                wordsDb = try Connection(wordsPath, readonly: true)
            }
            
            if let layoutPath = Bundle.main.path(forResource: "qpc-v1-15-lines", ofType: "db") {
                layoutDb = try Connection(layoutPath, readonly: true)
            }
            print("✅ database connected successfully")
        } catch {
            print("❌fail to conncet :\(error)")
        }
    }
    
    func getPageLines(_ page: Int) -> [MushafLine] {
        guard let wordsDb = wordsDb, let layoutDb = layoutDb else { return [] }
        var pageLines: [MushafLine] = []
        
        let pagesTable = Table("pages")
        let wordsTable = Table("words")
        
        let pageCol = Expression<Int>("page_number")
        let lineCol = Expression<Int>("line_number")
        let firstWordCol = Expression<Int?>("first_word_id")
        let lastWordCol = Expression<Int?>("last_word_id")
        
        let idCol = Expression<Int>("id")
        let textCol = Expression<String>("text")
        
        do {
            let linesQuery = pagesTable.filter(pageCol == page).order(lineCol)
            
            for lineRow in try layoutDb.prepare(linesQuery) {
                let lineNumber = lineRow[lineCol]
                var lineWords: [AyahWord] = []
                
                if let firstId = lineRow[firstWordCol], let lastId = lineRow[lastWordCol] {
                    
                    let wordsQuery = wordsTable.filter(idCol >= firstId && idCol <= lastId).order(idCol)
                    
                    for wordRow in try wordsDb.prepare(wordsQuery) {
                        let word = AyahWord(id: wordRow[idCol], text: wordRow[textCol])
                        lineWords.append(word)
                    }
                }
                
                pageLines.append(MushafLine(id: lineNumber, words: lineWords))
            }
        } catch {
            print("❌ error merge the data: \(error)")
        }
        
        return pageLines
    }
}
