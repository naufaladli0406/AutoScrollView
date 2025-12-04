//
//  OnboardingItem.swift
//  AutoScrollView
//
//  Created by Naufal Adli on 04/12/25.
//

import SwiftUI

struct OnboardingItem: Identifiable, Hashable {
    let id = UUID()
    let imageName: String
    let title: String
    let description: String
}
