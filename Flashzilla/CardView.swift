//
//  CardView.swift
//  Flashzilla
//
//  Created by Anmol Rastogi on 28/05/26.
//

import SwiftUI

struct CardView: View {
    let card: Card
    var removal: (() -> Void)? = nil
    @Environment(\.accessibilityDifferentiateWithoutColor)
    var accessibilityDifferentiateWithoutColor
    @Environment(\.accessibilityVoiceOverEnabled)
    var accessibilityVoiceOverEnabled

    @State private var isShowingAnswer = false
    @State private var offset = CGSize.zero
    var simulateAccessibilityDifferentiateWithoutColor: Bool?

    private var shouldDifferentiateWithoutColor: Bool {
        simulateAccessibilityDifferentiateWithoutColor
            ?? accessibilityDifferentiateWithoutColor
            || accessibilityVoiceOverEnabled
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .fill(
                    shouldDifferentiateWithoutColor
                        ? .white
                        : .white
                            .opacity(1 - Double(abs(offset.width / 50)))

                )
                .cardBackground(
                    for: offset,
                    shouldDifferentiateWithoutColor:
                        shouldDifferentiateWithoutColor
                )
                .shadow(radius: 10)

            VStack {
                if accessibilityVoiceOverEnabled {
                    Text(isShowingAnswer ? card.answer : card.prompt)
                        .font(.largeTitle)
                        .foregroundStyle(.black)
                } else {
                    Text(card.prompt)
                        .font(.largeTitle)
                        .foregroundStyle(.black)

                    if isShowingAnswer {
                        Text(card.answer)
                            .font(.title)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(20)
            .multilineTextAlignment(.center)
        }
        .frame(width: 450, height: 250)
        .rotationEffect(.degrees(offset.width / 5.0))
        .offset(x: offset.width * 5)
        .opacity(2 - Double(abs(offset.width / 50)))
        .accessibilityAddTraits(.isButton)
        .gesture(
            DragGesture()
                .onChanged { gesture in
                    offset = gesture.translation
                }
                .onEnded { _ in
                    if abs(offset.width) > 100 {
                        removal?()
                    } else {
                        offset = .zero
                    }
                }
        )
        .onTapGesture {
            isShowingAnswer.toggle()
        }
        .animation(.bouncy, value: offset)
    }
}

struct CardBackground: ViewModifier {
    let offset: CGSize
    let shouldDifferentiateWithoutColor: Bool

    func body(content: Content) -> some View {
        content
            .background(
                shouldDifferentiateWithoutColor
                    ? nil
                    : RoundedRectangle(cornerRadius: 25)
                        .fill(
                            offset.width == 0
                                ? .white
                                : (offset.width > 0 ? .green : .red)
                        )
            )
    }
}

extension View {
    func cardBackground(
        for offset: CGSize,
        shouldDifferentiateWithoutColor: Bool
    ) -> some View {
        modifier(
            CardBackground(
                offset: offset,
                shouldDifferentiateWithoutColor: shouldDifferentiateWithoutColor
            )
        )
    }
}

#Preview {
    CardView(
        card: .example,
        simulateAccessibilityDifferentiateWithoutColor: false
    )
}
