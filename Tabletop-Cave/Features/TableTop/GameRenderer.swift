//
//  GameRenderer.swift
//  NoBorders
//
//  Created by Yasmin Carloto on 08/08/25.
//

import TabletopKit
import RealityFoundation

@MainActor
class GameRenderer: TabletopGame.RenderDelegate {
    let root = Entity()
    
    init(entityRotation: simd_quatf) {
        root.transform.rotation = entityRotation
    }
}
