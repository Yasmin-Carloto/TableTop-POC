//
//  Seat.swift
//  NoBorders
//
//  Created by Yasmin Carloto on 08/08/25.
//

import TabletopKit

struct Seat: TableSeat {
    typealias State = TableSeatState
    var id: TableSeatIdentifier
    var initialState: State


    init(index: Int = 0, position: TableVisualState.Point2D) {
        id = .seat(index)
        initialState = .init(pose: .init(position: position, rotation: .init()))
    }
}
