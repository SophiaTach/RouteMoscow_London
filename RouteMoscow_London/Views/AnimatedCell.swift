//
//  AnimatedCell.swift
//  RouteMoscow_London
//
//  Created by Софья Тащян on 28.10.2025.
//

import SwiftUI

struct AnimatedCell<Content: View>: View {
    let content: Content
    let onTap: () -> Void
    @State private var isTapped = false

    init(@ViewBuilder content: () -> Content, onTap: @escaping () -> Void) {
        self.content = content()
        self.onTap = onTap
    }

    var body: some View {
        content
            .scaleEffect(isTapped ? 0.85 : 1.0)
            .opacity(isTapped ? 0.7 : 1.0)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.blue.opacity(isTapped ? 0.1 : 0))
                    .scaleEffect(isTapped ? 1.05 : 1.0)
            )
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isTapped)
            .onTapGesture {
                withAnimation(.spring(response: 0.2, dampingFraction: 0.7)) {
                    isTapped = true
                }
                
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                        isTapped = false
                    }
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    onTap()
                }
            }
    }
}
