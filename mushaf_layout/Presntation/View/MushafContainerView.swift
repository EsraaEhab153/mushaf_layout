//
//  MushafContainerView.swift
//  mushaf_layout
//
//  Created by Esraa Ehab on 15/07/2026.
//

import SwiftUI

struct MushafContainerView: View {
    @State private var currentPage = 1
    
    var body: some View {
        TabView(selection: $currentPage) {
            
            ForEach(1...604, id: \.self) { pageNum in
                MushafPageView(pageNumber: pageNum)
                    .tag(pageNum) 
            }
        }
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never)) 
        .environment(\.layoutDirection, .rightToLeft)
        .edgesIgnoringSafeArea(.all)
    }
}
