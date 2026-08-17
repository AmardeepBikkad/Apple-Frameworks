//
//  FrameworkViewModel.swift
//  Apple-Frameworks
//
//  Created by Amardeep Bikkad on 14/08/26.
//

import Foundation
import Combine

final class FrameworkViewModel: ObservableObject {
    var selectedFramework: Framework? {
        didSet {
            shouldShowDetailsView = true
        }
    }
    @Published var shouldShowDetailsView = false
}
