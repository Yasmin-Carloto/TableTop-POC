//
//  Tile.swift
//  NoBorders
//
//  Created by Yasmin Carloto on 08/08/25.
//

import _TabletopKit_RealityKit
import RealityFoundation

struct Tile: EntityEquipment {
    typealias State = BaseEquipmentState

    var id: EquipmentIdentifier
    var entity: Entity
    var initialState: State

    @MainActor
    init(index: Int, position: TableVisualState.Pose2D, entity: Entity) {
        self.id = .tile(index)
        self.entity = entity
        self.initialState = State(parentID: .tableCave(0), pose: position, entity: entity)
    }
}
