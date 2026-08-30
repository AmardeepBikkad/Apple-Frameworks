//
//  CustomDismissButton.swift
//  Apple-Frameworks
//
//  Created by Amardeep Bikkad on 30/08/26.
//

import SwiftUI

struct CustomDismissButton: View {
    @Binding var shouldShowDetailsView: Bool
    
    var body: some View {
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
    }
}

#Preview {
    CustomDismissButton(shouldShowDetailsView: .constant(false))
}
