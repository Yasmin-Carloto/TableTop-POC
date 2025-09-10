//
//  GameFacade.swift
//  NoBorders
//
//  Created by Yasmin Carloto on 08/08/25.
//

import SwiftUI
import RealityKit
import ImmersiveContent
import TabletopKit
import ARKit

final class GameFacade {
    private var tabletopGame: TabletopGame
    private let renderer: GameRenderer
    private var tableEntity: Table
    var setup: TableSetup
    
    var onInteractionStarted: ((TabletopKit.TabletopInteraction, TabletopGame) -> Void)?
    var onInteractionUpdated: ((TabletopKit.TabletopInteraction, TabletopGame) -> Void)?
    var onInteractionCancelled: ((TabletopKit.TabletopInteraction, TabletopGame) -> Void)?
    var onInteractionEnded: ((TabletopKit.TabletopInteraction, TabletopGame) -> Void)?
    
    var equipments: [any EntityEquipment]?
    private var seats: [Seat] = []
    
    @MainActor
    init(
        entityRotation: simd_quatf,
        seats: [Seat],
        equipments: [any EntityEquipment]?,
        tableWidth: Float,
        tableDepth: Float,
        cornerRadius: Float
    ) {
        self.renderer = GameRenderer(entityRotation: entityRotation)
        self.equipments = equipments
        self.seats = seats

        // 1. Cria a mesa
        let model = ModelEntity(mesh: .generatePlane(width: tableWidth, depth: tableDepth , cornerRadius: cornerRadius), materials: [ClearMaterial.material()])
        self.tableEntity = Table(entity: model)
        self.setup = TableSetup(tabletop: tableEntity)

        // 2. Adiciona assentos
        for seat in seats {
            setup.add(seat: seat)
        }

        // 3. Adiciona equipamentos e tokens
        for token in equipments ?? []{
            self.setup.add(equipment: token)
        }

        // 4. Cria o jogo
        self.tabletopGame = TabletopGame(tableSetup: setup)
        tabletopGame.addRenderDelegate(renderer)
        tabletopGame.claimAnySeat()
        tabletopGame.addObserver(GameObserver())
    }
    
    @MainActor
    private static func buildGame(tableEntity: Table, seats: [Seat], equipments: [any EntityEquipment], renderer: GameRenderer) -> TabletopGame {
        var newSetup = TableSetup(tabletop: tableEntity)
        for seat in seats { newSetup.add(seat: seat) }
        for eq in equipments { newSetup.add(equipment: eq) }
        
        let newGame = TabletopGame(tableSetup: newSetup)
        newGame.addRenderDelegate(renderer)
        newGame.claimAnySeat()
        newGame.addObserver(GameObserver())
        return newGame
    }
    
    func getRenderer() -> Entity {
        return renderer.root
    }
    
    func getTabletopGame() -> TabletopGame {
        return tabletopGame
    }

    func attachTo(_ parent: Entity) {
        renderer.root.addChild(tableEntity.entity)
        renderer.root.position.z = 0.011
        parent.addChild(renderer.root)
    }

    func createInteraction() -> GameInteraction {
        GameInteraction(game: tabletopGame,
                        onStarted: onInteractionStarted,
                        onUpdated: onInteractionUpdated,
                        onCancelled: onInteractionCancelled,
                        onEnded: onInteractionEnded)
    }
    
    @MainActor
    func addEquipment(_ equipment: any EntityEquipment) {
        equipments?.append(equipment)
        tabletopGame = Self.buildGame(tableEntity: tableEntity, seats: seats, equipments: equipments!, renderer: renderer)
    }
}
