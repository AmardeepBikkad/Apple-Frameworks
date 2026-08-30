//
//  FrameworkViewModel.swift
//  Apple-Frameworks
//
//  Created by Amardeep Bikkad on 14/08/26.
//

import Foundation
import Combine
import SwiftUI

final class FrameworkViewModel: ObservableObject {
    let columns: [GridItem] = [GridItem(.flexible()),
                                GridItem(.flexible()),
                                GridItem(.flexible())]
}
