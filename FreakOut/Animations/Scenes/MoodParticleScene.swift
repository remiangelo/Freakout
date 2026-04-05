//
//  MoodParticleScene.swift
//  FreakOut
//

import SpriteKit

class MoodParticleScene: SKScene {
    private var currentMood: String = "neutral"

    override func didMove(to view: SKView) {
        backgroundColor = .clear
        scaleMode = .resizeFill
    }

    func updateMood(_ mood: String) {
        currentMood = mood
        removeAllChildren()

        switch mood {
        case "happy":
            addStarEmitter(color: .systemGreen)
        case "calm":
            addStarEmitter(color: .systemCyan)
        case "sad":
            addDropEmitter(color: .systemBlue)
        case "angry":
            addBoltEmitter(color: .systemRed)
        case "stressed":
            addBoltEmitter(color: .systemPink)
        case "tired":
            addZzzEmitter(color: .systemPurple)
        case "anxious":
            addSparkEmitter(color: .systemYellow)
        case "energetic":
            addSparkEmitter(color: .systemOrange)
        default:
            addStarEmitter(color: .systemGray)
        }
    }

    func burst(at position: CGPoint, mood: String) {
        let emitter = SKEmitterNode()
        emitter.position = position
        emitter.particleBirthRate = 60
        emitter.numParticlesToEmit = 30
        emitter.particleLifetime = 1.0
        emitter.particleLifetimeRange = 0.5
        emitter.emissionAngleRange = .pi * 2
        emitter.particleSpeed = 150
        emitter.particleSpeedRange = 50
        emitter.particleAlpha = 1.0
        emitter.particleAlphaSpeed = -1.0
        emitter.particleScale = 0.3
        emitter.particleScaleRange = 0.2
        emitter.particleScaleSpeed = -0.2

        let texture = makePixelTexture(size: 8)
        texture.filteringMode = .nearest
        emitter.particleTexture = texture

        switch mood {
        case "happy": emitter.particleColor = .systemGreen
        case "calm": emitter.particleColor = .systemCyan
        case "sad": emitter.particleColor = .systemBlue
        case "angry": emitter.particleColor = .systemRed
        case "stressed": emitter.particleColor = .systemPink
        case "tired": emitter.particleColor = .systemPurple
        case "anxious": emitter.particleColor = .systemYellow
        case "energetic": emitter.particleColor = .systemOrange
        default: emitter.particleColor = .white
        }
        emitter.particleColorBlendFactor = 1.0

        addChild(emitter)
        emitter.run(.sequence([
            .wait(forDuration: 1.5),
            .removeFromParent()
        ]))
    }

    // MARK: - Emitters

    private func addStarEmitter(color: UIColor) {
        let emitter = makeBaseEmitter()
        emitter.particleTexture = makeStarTexture()
        emitter.particleColor = color
        emitter.particleBirthRate = 3
        emitter.particleSpeed = 20
        emitter.particleSpeedRange = 10
        emitter.particleScale = 0.2
        emitter.particleScaleRange = 0.1
        emitter.yAcceleration = -5
        emitter.particleRotationSpeed = 1.0
        addChild(emitter)
    }

    private func addSparkEmitter(color: UIColor) {
        let emitter = makeBaseEmitter()
        emitter.particleTexture = makePixelTexture(size: 6)
        emitter.particleColor = color
        emitter.particleBirthRate = 8
        emitter.particleSpeed = 60
        emitter.particleSpeedRange = 30
        emitter.particleScale = 0.15
        emitter.particleScaleRange = 0.1
        emitter.yAcceleration = -20
        addChild(emitter)
    }

    private func addDropEmitter(color: UIColor) {
        let emitter = makeBaseEmitter()
        emitter.particleTexture = makePixelTexture(size: 4)
        emitter.particleColor = color
        emitter.particleBirthRate = 5
        emitter.particleSpeed = 30
        emitter.emissionAngle = -.pi / 2
        emitter.emissionAngleRange = 0.3
        emitter.yAcceleration = -40
        emitter.particleScale = 0.2
        addChild(emitter)
    }

    private func addBoltEmitter(color: UIColor) {
        let emitter = makeBaseEmitter()
        emitter.particleTexture = makePixelTexture(size: 6)
        emitter.particleColor = color
        emitter.particleBirthRate = 10
        emitter.particleSpeed = 80
        emitter.particleSpeedRange = 40
        emitter.particleScale = 0.15
        emitter.particleScaleRange = 0.1
        emitter.particleLifetime = 0.5
        emitter.particleLifetimeRange = 0.3
        addChild(emitter)
    }

    private func addZzzEmitter(color: UIColor) {
        let emitter = makeBaseEmitter()
        emitter.particleTexture = makePixelTexture(size: 8)
        emitter.particleColor = color
        emitter.particleBirthRate = 1.5
        emitter.particleSpeed = 15
        emitter.emissionAngle = .pi / 4
        emitter.emissionAngleRange = 0.3
        emitter.particleScale = 0.25
        emitter.particleScaleSpeed = 0.05
        emitter.particleAlphaSpeed = -0.2
        emitter.yAcceleration = 10
        addChild(emitter)
    }

    // MARK: - Textures

    private func makeBaseEmitter() -> SKEmitterNode {
        let emitter = SKEmitterNode()
        emitter.position = CGPoint(x: size.width / 2, y: size.height / 2)
        emitter.particleLifetime = 3.0
        emitter.particleLifetimeRange = 1.0
        emitter.emissionAngleRange = .pi * 2
        emitter.particleAlpha = 0.8
        emitter.particleAlphaSpeed = -0.2
        emitter.particleColorBlendFactor = 1.0
        emitter.particleBlendMode = .add
        return emitter
    }

    private func makePixelTexture(size: Int) -> SKTexture {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size))
        let image = renderer.image { ctx in
            UIColor.white.setFill()
            ctx.fill(CGRect(x: 0, y: 0, width: size, height: size))
        }
        let texture = SKTexture(image: image)
        texture.filteringMode = .nearest
        return texture
    }

    private func makeStarTexture() -> SKTexture {
        let size = 16
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size))
        let image = renderer.image { ctx in
            let context = ctx.cgContext
            UIColor.white.setFill()
            // Simple 4-point star pixel art
            let pixels: [(Int, Int)] = [
                (7, 0), (8, 0),
                (7, 1), (8, 1),
                (6, 2), (7, 2), (8, 2), (9, 2),
                (0, 7), (1, 7), (2, 7), (3, 7), (4, 7), (5, 7), (6, 7), (7, 7), (8, 7), (9, 7), (10, 7), (11, 7), (12, 7), (13, 7), (14, 7), (15, 7),
                (0, 8), (1, 8), (2, 8), (3, 8), (4, 8), (5, 8), (6, 8), (7, 8), (8, 8), (9, 8), (10, 8), (11, 8), (12, 8), (13, 8), (14, 8), (15, 8),
                (6, 9), (7, 9), (8, 9), (9, 9),
                (7, 13), (8, 13),
                (7, 14), (8, 14),
                (6, 13), (7, 13), (8, 13), (9, 13),
                (7, 15), (8, 15),
            ]
            for (x, y) in pixels {
                context.fill(CGRect(x: x, y: y, width: 1, height: 1))
            }
        }
        let texture = SKTexture(image: image)
        texture.filteringMode = .nearest
        return texture
    }
}
