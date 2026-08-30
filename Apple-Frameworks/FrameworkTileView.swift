//
//  FrameworkTileView.swift
//  Apple-Frameworks
//
//  Created by Amardeep Bikkad on 14/08/26.
//

import SwiftUI

struct FrameworkTileView: View {
    var name: String
    var image: String
    
    var body: some View {
        VStack {
            Image(image)
                .resizable()
                .frame(width: 100, height: 100)
                .aspectRatio(contentMode: .fit)
            Text(name)
                .font(.system(size: 25, weight: .semibold, design: .rounded))
                .scaledToFit()
                .minimumScaleFactor(0.5)
                .foregroundStyle(Color(.label))
        }
    }
}

#Preview {
    FrameworkTileView(name: "ARKit", image: "arkit")
}
