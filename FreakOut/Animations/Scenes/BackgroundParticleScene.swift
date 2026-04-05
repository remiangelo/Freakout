//
//  BackgroundParticleScene.swift
//  FreakOut
//

import SpriteKit
import SwiftUI

class BackgroundParticleScene: SKScene {

    // MARK: - Layer nodes

    private var wavePixels: [[SKSpriteNode]] = []   // [row][col]
    private var microParticles: [SKSpriteNode] = []
    private var foregroundParticles: [SKSpriteNode] = []

    private var time: TimeInterval = 0
    private var moodColor: UIColor = .systemGray
    private var currentTab: Int = 0

    // Mood-reactive parameters
    private var waveAmplitude: CGFloat = 12
    private var waveSpeed: CGFloat = 1.0

    // MARK: - Configuration

    private let waveRows = 8
    private let waveCols = 25
    private let microCount = 65
    private let foregroundCount = 12

    // Tab color tints
    private let tabTints: [UIColor] = [
        .systemCyan,    // Home
        .systemGreen,   // Log
        .systemPurple,  // History
        .systemGray     // Settings
    ]

    // MARK: - Lifecycle

    override func didMove(to view: SKView) {
        backgroundColor = .clear
        scaleMode = .resizeFill
        createWavePixels()
        createMicroParticles()
        createForegroundParticles()
    }

    // MARK: - Public API

    func updateMoodColor(_ color: UIColor) {
        moodColor = color
        // Tint wave rows toward mood color
        for row in wavePixels {
            for pixel in row {
                pixel.run(SKAction.colorize(with: color, colorBlendFactor: 0.6, duration: 1.0))
            }
        }
    }

    func updateMood(_ mood: MoodType) {
        updateMoodColor(UIColor(mood.color))
        switch mood {
        case .stressed, .angry:
            waveAmplitude = 22
            waveSpeed = 1.6
        case .anxious, .energetic:
            waveAmplitude = 16
            waveSpeed = 1.3
        case .calm, .tired:
            waveAmplitude = 6
            waveSpeed = 0.6
        case .sad:
            waveAmplitude = 8
            waveSpeed = 0.5
        default:
            waveAmplitude = 12
            waveSpeed = 1.0
        }
    }

    func updateForTab(_ tab: Int) {
        currentTab = tab
        let tint = tabTints[min(tab, tabTints.count - 1)]
        // Subtle color shift on wave pixels
        for row in wavePixels {
            for pixel in row {
                pixel.run(SKAction.colorize(with: tint, colorBlendFactor: 0.3, duration: 0.5))
            }
        }
        burstAtCenter()
    }

    // MARK: - Burst effect

    private func burstAtCenter() {
        let center = CGPoint(x: size.width / 2, y: size.height / 2)
        let tint = tabTints[min(currentTab, tabTints.count - 1)]
        let burstCount = 15

        for _ in 0..<burstCount {
            let px = CGFloat.random(in: 3...6)
            let node = SKSpriteNode(color: tint, size: CGSize(width: px, height: px))
            node.position = center
            node.alpha = 0.5
            node.zPosition = 10

            let angle = CGFloat.random(in: 0...(2 * .pi))
            let distance = CGFloat.random(in: 60...160)
            let dx = cos(angle) * distance
            let dy = sin(angle) * distance

            addChild(node)

            let move = SKAction.moveBy(x: dx, y: dy, duration: Double.random(in: 0.4...0.8))
            move.timingMode = .easeOut
            let fade = SKAction.fadeOut(withDuration: Double.random(in: 0.5...0.9))
            let group = SKAction.group([move, fade])
            node.run(SKAction.sequence([group, .removeFromParent()]))
        }
    }

    // MARK: - Create layers

    private func createWavePixels() {
        wavePixels.removeAll()
        guard size.width > 0, size.height > 0 else { return }

        for row in 0..<waveRows {
            var rowNodes: [SKSpriteNode] = []
            let depth = CGFloat(row) / CGFloat(waveRows - 1) // 0 = back, 1 = front
            let pixelSize = 2 + depth * 3   // 2-5px
            let alpha = 0.04 + depth * 0.12 // 0.04-0.16
            let yBase = (CGFloat(row) + 0.5) / CGFloat(waveRows) * size.height

            for col in 0..<waveCols {
                let node = SKSpriteNode(color: .white, size: CGSize(width: pixelSize, height: pixelSize))
                let xBase = (CGFloat(col) + 0.5) / CGFloat(waveCols) * size.width
                node.position = CGPoint(x: xBase, y: yBase)
                node.alpha = alpha
                node.color = moodColor
                node.colorBlendFactor = 0.5
                node.zPosition = CGFloat(row)

                node.userData = [
                    "baseX": xBase,
                    "baseY": yBase,
                    "depth": depth,
                    "phase": CGFloat(col) * 0.35 + CGFloat(row) * 0.6
                ]

                rowNodes.append(node)
                addChild(node)
            }
            wavePixels.append(rowNodes)
        }
    }

    private func createMicroParticles() {
        microParticles.removeAll()
        guard size.width > 0, size.height > 0 else { return }

        for _ in 0..<microCount {
            let px = CGFloat.random(in: 1...2)
            let node = SKSpriteNode(color: .white, size: CGSize(width: px, height: px))
            node.position = CGPoint(
                x: CGFloat.random(in: 0...size.width),
                y: CGFloat.random(in: 0...size.height)
            )
            node.alpha = CGFloat.random(in: 0.05...0.15)
            node.zPosition = 5

            node.userData = [
                "vx": CGFloat.random(in: -8...8),
                "vy": CGFloat.random(in: -8...8)
            ]

            microParticles.append(node)
            addChild(node)
        }
    }

    private func createForegroundParticles() {
        foregroundParticles.removeAll()
        guard size.width > 0, size.height > 0 else { return }

        for _ in 0..<foregroundCount {
            let px = CGFloat.random(in: 5...8)
            let node = SKSpriteNode(color: .white, size: CGSize(width: px, height: px))
            node.position = CGPoint(
                x: CGFloat.random(in: 0...size.width),
                y: CGFloat.random(in: 0...size.height)
            )
            node.alpha = CGFloat.random(in: 0.2...0.4)
            node.color = moodColor
            node.colorBlendFactor = 0.4
            node.zPosition = 8

            node.userData = [
                "vx": CGFloat.random(in: -30...30),
                "vy": CGFloat.random(in: -15...15),
                "bobPhase": CGFloat.random(in: 0...(2 * .pi)),
                "bobAmp": CGFloat.random(in: 8...20),
                "baseY": node.position.y
            ]

            foregroundParticles.append(node)
            addChild(node)
        }
    }

    // MARK: - Update loop

    override func update(_ currentTime: TimeInterval) {
        let dt: CGFloat = time == 0 ? 0 : CGFloat(currentTime - time)
        time = currentTime
        guard dt > 0, dt < 1 else { return } // skip first frame / huge jumps

        updateWaves(dt)
        updateMicroParticles(dt)
        updateForegroundParticles(dt)
    }

    private func updateWaves(_ dt: CGFloat) {
        let t = CGFloat(time) * waveSpeed
        for row in wavePixels {
            for pixel in row {
                guard let data = pixel.userData,
                      let baseX = data["baseX"] as? CGFloat,
                      let baseY = data["baseY"] as? CGFloat,
                      let depth = data["depth"] as? CGFloat,
                      let phase = data["phase"] as? CGFloat else { continue }

                let speed = 0.4 + depth * 0.8 // back slower, front faster
                let amp = waveAmplitude * (0.4 + depth * 0.6)

                let offsetX = sin(t * speed + phase) * amp
                let offsetY = cos(t * speed * 0.6 + phase * 1.3) * amp * 0.4

                pixel.position.x = baseX + offsetX
                pixel.position.y = baseY + offsetY

                // Subtle alpha pulse
                let baseAlpha = 0.04 + depth * 0.12
                pixel.alpha = baseAlpha + 0.03 * sin(t * 1.2 + phase)
            }
        }
    }

    private func updateMicroParticles(_ dt: CGFloat) {
        for particle in microParticles {
            guard let data = particle.userData,
                  let vx = data["vx"] as? CGFloat,
                  let vy = data["vy"] as? CGFloat else { continue }

            particle.position.x += vx * dt
            particle.position.y += vy * dt

            // Wrap around
            if particle.position.x < -5 { particle.position.x = size.width + 5 }
            if particle.position.x > size.width + 5 { particle.position.x = -5 }
            if particle.position.y < -5 { particle.position.y = size.height + 5 }
            if particle.position.y > size.height + 5 { particle.position.y = -5 }
        }
    }

    private func updateForegroundParticles(_ dt: CGFloat) {
        let t = CGFloat(time)
        for particle in foregroundParticles {
            guard let data = particle.userData,
                  let vx = data["vx"] as? CGFloat,
                  let vy = data["vy"] as? CGFloat,
                  let bobPhase = data["bobPhase"] as? CGFloat,
                  let bobAmp = data["bobAmp"] as? CGFloat,
                  var baseY = data["baseY"] as? CGFloat else { continue }

            // Drift
            particle.position.x += vx * dt
            baseY += vy * dt
            particle.userData?["baseY"] = baseY

            // Bob
            particle.position.y = baseY + sin(t * 0.8 + bobPhase) * bobAmp

            // Alpha pulse
            particle.alpha = 0.25 + 0.15 * sin(t * 0.6 + bobPhase)

            // Wrap around
            if particle.position.x < -10 { particle.position.x = size.width + 10 }
            if particle.position.x > size.width + 10 { particle.position.x = -10 }
            if particle.position.y < -20 {
                particle.position.y = size.height + 10
                particle.userData?["baseY"] = particle.position.y
            }
            if particle.position.y > size.height + 20 {
                particle.position.y = -10
                particle.userData?["baseY"] = particle.position.y
            }
        }
    }

    // MARK: - Size changes

    override func didChangeSize(_ oldSize: CGSize) {
        super.didChangeSize(oldSize)
        guard size.width > 0, size.height > 0 else { return }

        // Rebuild all layers on size change
        removeAllChildren()
        wavePixels.removeAll()
        microParticles.removeAll()
        foregroundParticles.removeAll()

        createWavePixels()
        createMicroParticles()
        createForegroundParticles()
    }
}
