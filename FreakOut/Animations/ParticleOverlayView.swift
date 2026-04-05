//
//  ParticleOverlayView.swift
//  FreakOut
//

import SwiftUI
import SpriteKit

struct ParticleOverlayView: View {
    var activeTab: Int = 0

    @State private var scene: BackgroundParticleScene = {
        let scene = BackgroundParticleScene()
        scene.backgroundColor = .clear
        scene.scaleMode = .resizeFill
        return scene
    }()

    var body: some View {
        SpriteView(scene: scene, options: [.allowsTransparency])
            .ignoresSafeArea()
            .allowsHitTesting(false)
            .onChange(of: activeTab) { _, newTab in
                scene.updateForTab(newTab)
            }
    }

    func updateMoodColor(_ color: UIColor) {
        scene.updateMoodColor(color)
    }
}

#Preview {
    ZStack {
        Color.black
        ParticleOverlayView()
    }
}
