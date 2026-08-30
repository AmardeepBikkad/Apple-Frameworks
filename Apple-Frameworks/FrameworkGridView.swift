//
//  FrameworkGridView.swift
//  Apple-Frameworks
//
//  Created by Amardeep Bikkad on 14/08/26.
//

import SwiftUI

struct FrameworkGridView: View {
    @StateObject var viewModel = FrameworkViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: viewModel.columns) {
                    ForEach(MockData.frameworks) { framework in
                        NavigationLink(value: framework) {
                            FrameworkTileView(name: framework.name, image: framework.imageName)
                        }
                    }
                }
            }
            .navigationTitle("🍎 Frameworks")
            .navigationDestination(for: Framework.self) { framework in
                FrameworksDetailView(framework: framework)
            }
//            .sheet(isPresented: $viewModel.shouldShowDetailsView) {
//                FrameworksDetailView(framework: viewModel.selectedFramework!, shouldShowDetailsView: $viewModel.shouldShowDetailsView)
//            }
        }
        
    }
}

#Preview {
    FrameworkGridView()
}
