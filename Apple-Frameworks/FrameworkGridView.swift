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
    @StateObject var viewModel = FrameworkViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns) {
                    ForEach(MockData.frameworks) { framework in
                        FrameworkTileView(name: framework.name, image: framework.imageName)
                            .onTapGesture {
                                viewModel.selectedFramework = framework
                            }
                    }
                }
            }
            .navigationTitle("🍎 Frameworks")
            .sheet(isPresented: $viewModel.shouldShowDetailsView) {
                FrameworksDetailView(framework: viewModel.selectedFramework!, shouldShowDetailsView: $viewModel.shouldShowDetailsView)
            }
        }
        
    }
}

#Preview {
    FrameworkGridView()
}
