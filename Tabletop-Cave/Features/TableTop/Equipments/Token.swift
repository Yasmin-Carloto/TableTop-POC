//
//  Token.swift
//  NoBorders
//
//  Created by Yasmin Carloto on 08/08/25.
//

import _TabletopKit_RealityKit
import RealityFoundation

struct Token: EntityEquipment {
    typealias State = BaseEquipmentState

    var id: EquipmentIdentifier
    var entity: Entity
    var initialState: State

    @MainActor
    init(index: Int, position: TableVisualState.Pose2D, entity: Entity, parentId: EquipmentIdentifier) {
        self.id = .piece(index)
        self.entity = entity
        self.initialState = State(parentID: parentId, pose: position, entity: entity)
    }
}
