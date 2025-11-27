//
//  ramjiAnimation.swift
//  RadhaChantingApp
//
//  Created by Sainath bamen on 22/09/25.
//



import SwiftUI

struct RotatingCircleTextView: View {
    @State private var rotate = false
    
    let text = "जय श्रीराम जय श्रीराम जय श्रीराम जय श्रीराम"
    
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.clear) // 👈 Background hata diya
                .frame(width: 300, height: 300)
                .overlay(
                    CircleText(text: text, radius: 150)
                )
                .rotationEffect(.degrees(rotate ? 360 : 0))
                .animation(.linear(duration: 10).repeatForever(autoreverses: false), value: rotate)
        }
        .onAppear {
            rotate = true
        }
    }
}

struct CircleText: View {
    let text: String
    let radius: CGFloat
    
    var body: some View {
        ZStack {
            ForEach(Array(text.enumerated()), id: \.offset) { index, char in
                let angle = Double(index) * (360.0 / Double(text.count))
                Text(String(char))
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.orange)
                    .rotationEffect(.degrees(angle))
                    .offset(
                        x: radius * cos(angle * .pi / 180),
                        y: radius * sin(angle * .pi / 180)
                    )
            }
        }
    }
}
