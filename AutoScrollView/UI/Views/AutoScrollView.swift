//
//  AutoScrollView.swift
//  AutoScrollView
//
//  Created by Naufal Adli on 04/12/25.
//

import SwiftUI
import Combine

let onboardingItems = [
    OnboardingItem(imageName: "n1", title: "Winter Escape", description: "Embrace the stillness of icy lakes and pine-covered mountains. A tranquil retreat where time stands still"),
    OnboardingItem(imageName: "n2", title: "Into the Heights", description: "Dramatic ridges and witness the raw power of untouched nature. The summit is just the beginning"),
    OnboardingItem(imageName: "n3", title: "Mystic Landmark", description: "Step into a fairytale fortress surrounded by tides and legend. Where history and mystery rise from the sea")
]

struct AutoScrollView: View {
    @State var visibleItem = onboardingItems.first
    @State var currentIndex: Int = 0
    @State var direction = 1
    @State var autoScrollEnabled = true

    let timer = Timer.publish(every: 4, on: .main, in: .common).autoconnect()

    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.gray.opacity(0.1).ignoresSafeArea()
                VStack(spacing: 54) {
                    Text("Skip")
                        .bold()
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .padding()

                    ScrollView(.horizontal) {
                        HStack(spacing: 20) {
                            ForEach(onboardingItems) { item in
                                Image(item.imageName)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 220, height: 290)
                                    .cornerRadius(25)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 25)
                                            .stroke(lineWidth: 4)
                                            .padding(-1)
                                            .foregroundStyle(.white)
                                    )
                                    .id(item)
                                    .scrollTransition { content, phase in
                                        content
                                            .opacity(phase.isIdentity ? 1.0 : 0.3)
                                            .scaleEffect(phase.isIdentity ? 1 : 0.8)
                                            .offset(y: phase.isIdentity ? -10 : 30)
                                    }
                            }
                        }
                        .scrollTargetLayout()
                        .frame(height: 330)
                    }
                    .contentMargins(.horizontal, (geo.size.width - 220) / 2)
                    .scrollIndicators(.hidden)
                    .scrollTargetBehavior(.viewAligned)
                    .scrollPosition(id: $visibleItem)
                    .offset(y: -30)

                    OnboardingFooterView(item: visibleItem)
                }
            }
        }
        .onReceive(timer) { _ in
            guard autoScrollEnabled else { return }

            currentIndex += direction

            if currentIndex == onboardingItems.count {
                direction = -1
                currentIndex = onboardingItems.count - 2
            } else if currentIndex < 0 {
                direction = 1
                currentIndex = 1
            }

            visibleItem = onboardingItems[currentIndex]
        }
        .onChange(of: visibleItem) { _, newItem in
            if let newItem, newItem != onboardingItems[currentIndex] {
                autoScrollEnabled = false

                withAnimation(.linear(duration: 0.5)) {
                    currentIndex = onboardingItems.firstIndex(of: newItem) ?? currentIndex
                }
            }
        }
        .animation(.easeInOut(duration: 0.8), value: currentIndex)
        .animation(.easeInOut(duration: 0.8), value: visibleItem)
    }
}


