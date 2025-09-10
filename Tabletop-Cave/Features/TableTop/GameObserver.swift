//
//  GameObserver.swift
//  NoBorders
//
//  Created by Yasmin Carloto on 08/08/25.
//

import TabletopKit

@MainActor
class GameObserver: TabletopGame.Observer {
    nonisolated func actionIsPending(_ action: some TabletopAction,
                         oldSnapshot: TableSnapshot,
                         newSnapshot: TableSnapshot) {
        for equipment in newSnapshot.equipmentIDs() {
            print(equipment)
        }
    }

    nonisolated func actionWasConfirmed(_ action: some TabletopAction,
                            oldSnapshot: TableSnapshot,
                            newSnapshot: TableSnapshot) {
    }
}
