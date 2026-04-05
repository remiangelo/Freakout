//
//  MascotView.swift
//  FreakOut
//

import SwiftUI
import SpriteKit

struct MascotView: View {
    var mood: MoodType = .neutral
    var size: CGFloat = 80

    @State private var bounceOffset: CGFloat = 0
    @State private var rotation: Double = 0
    @State private var scale: CGFloat = 1.0

    var body: some View {
        ZStack {
            // Mascot body
            MascotShape(mood: mood)
                .frame(width: size, height: size)
                .offset(y: bounceOffset)
                .rotationEffect(.degrees(rotation))
                .scaleEffect(scale)
        }
        .onChange(of: mood) { _, newMood in
            animateForMood(newMood)
        }
        .onAppear {
            startIdleAnimation()
        }
    }

    private func startIdleAnimation() {
        withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
            bounceOffset = -5
        }
    }

    private func animateForMood(_ mood: MoodType) {
        switch mood {
        case .happy:
            withAnimation(.spring(duration: 0.3).repeatCount(3, autoreverses: true)) {
                bounceOffset = -15
                scale = 1.1
            }
        case .stressed, .angry:
            withAnimation(.easeInOut(duration: 0.1).repeatCount(6, autoreverses: true)) {
                rotation = 5
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                withAnimation { rotation = 0 }
            }
        case .sad:
            withAnimation(.easeInOut(duration: 0.5)) {
                scale = 0.9
                bounceOffset = 5
            }
        case .tired:
            withAnimation(.easeInOut(duration: 1.0)) {
                scale = 0.95
                bounceOffset = 3
            }
        case .calm:
            withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                scale = 1.05
            }
        default:
            startIdleAnimation()
        }
    }
}

struct MascotShape: View {
    var mood: MoodType

    var body: some View {
        Canvas { context, canvasSize in
            let s = min(canvasSize.width, canvasSize.height)
            let px = s / 16 // pixel unit

            // Body (rounded ghost shape)
            let bodyColor = mood.color

            // Main body
            let bodyRect = CGRect(x: 3*px, y: 2*px, width: 10*px, height: 10*px)
            context.fill(Path(roundedRect: bodyRect, cornerRadius: 3*px), with: .color(bodyColor))

            // Bottom bumps (ghost feet)
            for i in 0..<3 {
                let bx = (3 + CGFloat(i) * 3.5) * px
                let bump = Path(ellipseIn: CGRect(x: bx, y: 10*px, width: 3*px, height: 4*px))
                context.fill(bump, with: .color(bodyColor))
            }

            // Eyes
            let eyeColor: Color = .white
            let pupilColor: Color = mood == .tired ? bodyColor : .black

            // Left eye
            context.fill(Path(ellipseIn: CGRect(x: 5*px, y: 5*px, width: 2.5*px, height: eyeHeight(px))), with: .color(eyeColor))
            if mood != .tired {
                context.fill(Path(ellipseIn: CGRect(x: 5.5*px, y: 5.5*px, width: 1.5*px, height: 1.5*px)), with: .color(pupilColor))
            }

            // Right eye
            context.fill(Path(ellipseIn: CGRect(x: 9*px, y: 5*px, width: 2.5*px, height: eyeHeight(px))), with: .color(eyeColor))
            if mood != .tired {
                context.fill(Path(ellipseIn: CGRect(x: 9.5*px, y: 5.5*px, width: 1.5*px, height: 1.5*px)), with: .color(pupilColor))
            }

            // Mouth
            drawMouth(context: &context, px: px)

            // Blush for happy
            if mood == .happy {
                context.fill(Path(ellipseIn: CGRect(x: 3.5*px, y: 7.5*px, width: 2*px, height: 1*px)), with: .color(.pink.opacity(0.4)))
                context.fill(Path(ellipseIn: CGRect(x: 10.5*px, y: 7.5*px, width: 2*px, height: 1*px)), with: .color(.pink.opacity(0.4)))
            }
        }
    }

    private func eyeHeight(_ px: CGFloat) -> CGFloat {
        switch mood {
        case .tired: return 1 * px // squinted
        case .stressed, .angry: return 2 * px // wide
        default: return 2.5 * px
        }
    }

    private func drawMouth(context: inout GraphicsContext, px: CGFloat) {
        var path = Path()
        switch mood {
        case .happy:
            path.move(to: CGPoint(x: 6*px, y: 8.5*px))
            path.addQuadCurve(to: CGPoint(x: 10*px, y: 8.5*px), control: CGPoint(x: 8*px, y: 10.5*px))
        case .sad:
            path.move(to: CGPoint(x: 6*px, y: 9.5*px))
            path.addQuadCurve(to: CGPoint(x: 10*px, y: 9.5*px), control: CGPoint(x: 8*px, y: 7.5*px))
        case .angry, .stressed:
            path.move(to: CGPoint(x: 6*px, y: 9*px))
            path.addLine(to: CGPoint(x: 10*px, y: 8.5*px))
        default:
            path.move(to: CGPoint(x: 6.5*px, y: 9*px))
            path.addLine(to: CGPoint(x: 9.5*px, y: 9*px))
        }
        context.stroke(path, with: .color(.black), lineWidth: max(px * 0.5, 1))
    }
}

#Preview {
    HStack(spacing: 20) {
        ForEach([MoodType.happy, .sad, .angry, .tired, .calm], id: \.self) { mood in
            VStack {
                MascotView(mood: mood, size: 64)
                PixelIcon(type: mood.pixelIconType, size: 16, color: mood.color)
            }
        }
    }
    .padding()
}
