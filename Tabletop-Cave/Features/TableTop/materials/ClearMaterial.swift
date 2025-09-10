//
//  ClearMaterial.swift
//  NoBorders
//
//  Created by Yasmin Carloto on 29/08/25.
//

import RealityFoundation

struct ClearMaterial {
    static func material() -> UnlitMaterial {
        var clearMat = UnlitMaterial()
        clearMat.blending = .transparent(opacity: .init(scale: 0.0))
        return clearMat
    }
}
