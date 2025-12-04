//
//  OnboardingFooterView.swift
//  OnboardingFooterView
//
//  Created by Naufal Adli on 04/12/25.
//

import SwiftUI
import Combine

struct OnboardingFooterView: View {
    let item: OnboardingItem?

    var body: some View {
        VStack {
            if let item {
                VStack(spacing: 10) {
                    Text(item.title)
                        .font(.largeTitle)
                        .bold()

                    Text(item.description)
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                        .foregroundStyle(.secondary)
                }
                .contentTransition(.numericText())
                .offset(y: -50)
            }

            VStack(spacing: 10) {
                Text("Terms & Privacy Policy")
                    .foregroundStyle(.blue)

                Button {
                   
                } label: {
                    HStack {
                        Image(systemName: "applelogo")
                            .font(.title2)
                        Text("Continue with Apple").bold()
                    }
                }
                .shimmer(speed: 4, color: .white, angle: -30)
                .foregroundStyle(.black)
                .frame(maxWidth: .infinity)
                .frame(height: 55)
                .foregroundStyle(.white)
                .background(.primary, in: .capsule)
                .padding()
            }
            .tint(.primary)
        }
    }
}
