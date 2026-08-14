//
//  FrameworkGridView.swift
//  Apple-Frameworks
//
//  Created by Amardeep Bikkad on 14/08/26.
//

import SwiftUI

struct FrameworkGridView: View {
    let columns: [GridItem] = [GridItem(.flexible()),
                                GridItem(.flexible()),
                                GridItem(.flexible())]
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns) {
                    ForEach(MockData.frameworks) { framework in
                        frameworkTileView(name: framework.name, image: framework.imageName)
                    }
                }
            }
            .navigationTitle("🍎 Frameworks")
        }
        
    }
    
    @ViewBuilder
    func frameworkTileView(name: String, image: String) -> some View {
        VStack {
            Image(image)
                .resizable()
                .frame(width: 100, height: 100)
                .aspectRatio(contentMode: .fit)
            Text(name)
                .font(.system(size: 25, weight: .semibold, design: .rounded))
                .scaledToFit()
                .minimumScaleFactor(0.5)
        }
    }
}

#Preview {
    FrameworkGridView()
}
