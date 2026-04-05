//
//  AchievementScene.swift
//  FreakOut
//

import SpriteKit

class AchievementScene: SKScene {
    override func didMove(to view: SKView) {
        backgroundColor = .clear
        scaleMode = .resizeFill
    }

    func celebrate(title: String) {
        removeAllChildren()

        // Confetti burst
        let colors: [UIColor] = [.systemRed, .systemGreen, .systemBlue, .systemYellow, .systemOrange, .systemPurple]

        for color in colors {
            let emitter = SKEmitterNode()
            emitter.position = CGPoint(x: size.width / 2, y: size.height / 2)
            emitter.particleBirthRate = 40
            emitter.numParticlesToEmit = 20
            emitter.particleLifetime = 2.0
            emitter.particleLifetimeRange = 0.5
            emitter.emissionAngleRange = .pi * 2
            emitter.particleSpeed = 200
            emitter.particleSpeedRange = 100
            emitter.yAcceleration = -200
            emitter.particleAlpha = 1.0
            emitter.particleAlphaSpeed = -0.4
            emitter.particleScale = 0.2
            emitter.particleScaleRange = 0.15
            emitter.particleRotationSpeed = 3.0
            emitter.particleColor = color
            emitter.particleColorBlendFactor = 1.0
            emitter.particleBlendMode = .alpha

            let texture = makeConfettiTexture()
            texture.filteringMode = .nearest
            emitter.particleTexture = texture

            addChild(emitter)
        }

        // Title label
        let label = SKLabelNode(text: title)
        label.fontName = "PressStart2P-Regular"
        label.fontSize = 14
        label.fontColor = .white
        label.position = CGPoint(x: size.width / 2, y: size.height / 2)
        label.alpha = 0
        label.setScale(0.5)
        addChild(label)

        label.run(.sequence([
            .wait(forDuration: 0.2),
            .group([
                .fadeIn(withDuration: 0.3),
                .scale(to: 1.0, duration: 0.3)
            ]),
            .wait(forDuration: 2.0),
            .fadeOut(withDuration: 0.5),
            .removeFromParent()
        ]))

        // Auto-dismiss scene contents
        run(.sequence([
            .wait(forDuration: 3.5),
            .run { [weak self] in self?.removeAllChildren() }
        ]))
    }

    private func makeConfettiTexture() -> SKTexture {
        let size = 8
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size))
        let image = renderer.image { ctx in
            UIColor.white.setFill()
            ctx.fill(CGRect(x: 1, y: 0, width: size - 2, height: size))
        }
        return SKTexture(image: image)
    }
}
