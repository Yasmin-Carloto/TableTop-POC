//
//  Table.swift
//  NoBorders
//
//  Created by Yasmin Carloto on 08/08/25.
//

import _TabletopKit_RealityKit
import RealityFoundation

struct Table: EntityTabletop {
    var id: EquipmentIdentifier
    var shape: TabletopShape
    var entity: Entity
    
    init(entity: Entity) {
        self.entity = entity
        self.shape = .rectangular(entity: self.entity)
        self.id = .tableCave(0)
    }
}
