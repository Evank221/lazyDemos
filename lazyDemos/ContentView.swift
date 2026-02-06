//
//  ContentView.swift
//  lazyDemos
//
//  Created by HARO, EVAN on 2/6/26.
//

import SwiftUI

struct ContentView: View {
    @State private var columns = [
        GridItem(.flexible(maximum: 110)),
        GridItem(.flexible(maximum: 200)),
    ]
    var body: some View {
        ScrollView(.horizontal){
            
            LazyHGrid(rows: columns) {
                ForEach(0..<1000) { i in
                        let _ = print("dang \(i)")
                        RedandCyanView()
                }
            }

        }
        .padding()
        
    }
}
    struct RedandCyanView: View {
        var body: some View {
            ZStack{
                Color(.red)
                Rectangle()
                    .fill(.cyan)
                    .frame(width: 100, height: 100)
            }
        }
    }

#Preview {
    ContentView()
}

