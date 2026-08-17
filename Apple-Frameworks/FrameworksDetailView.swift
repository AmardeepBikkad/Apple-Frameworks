//
//  FrameworksDetailView.swift
//  Apple-Frameworks
//
//  Created by Amardeep Bikkad on 14/08/26.
//

import SwiftUI

struct FrameworksDetailView: View {
    var framework: Framework
    @Binding var shouldShowDetailsView: Bool
    @State private var isShowingSafariView: Bool = false
    
    var body: some View {
        VStack {
            HStack {
                Spacer()
                Button {
                    shouldShowDetailsView = false
                } label: {
                    Image(systemName: "xmark")
                        .foregroundStyle(Color(.label))
                        .frame(width: 44, height: 44)
                        .imageScale(.large)
                }
                .padding(.leading)
            }
            Spacer()
            FrameworkTileView(name: framework.name, image: framework.imageName)
            Text(framework.description)
                .font(.system(size: 18))
                .padding()
            Spacer()
            Button("Learn More") {
                isShowingSafariView = true
            }
            .frame(width: 250, height: 50)
            .background(Color.orange)
            .clipShape(.rect)
            .cornerRadius(20)
            .foregroundStyle(.white)
            .font(.system(size: 22, weight: .semibold))
            .padding()
        }
        .fullScreenCover(isPresented: $isShowingSafariView) {
            SafariView(url: (URL(string: framework.urlString) ?? URL(string: "www.apple.com"))!)
        }
    }
}

#Preview {
    FrameworksDetailView(framework: MockData.sampleFramework, shouldShowDetailsView: .constant(false))
}
