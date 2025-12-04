//
//  ShimmerExt.swift
//  AutoScrollView
//
//  Created by Naufal Adli on 04/12/25.
//

import SwiftUI

extension View {
    func shimmer(speed: Double = 1, color: Color = .white, angle: Double = 0) -> some View {
        self.overlay(Color.white.opacity(0.2))
    }
}
