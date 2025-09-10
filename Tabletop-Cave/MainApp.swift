//
//  MainApp.swift
//  Tabletop-Cave
//
//  Created by Yasmin Carloto on 03/09/25.
//

import SwiftUI
import SwiftData

@main
struct MainApp: App {
    var caveAssembler = CaveAssembler()
    var mountainAssembler = MountainAssembler()

    var body: some Scene {
        // Cena de janela 2D
        WindowGroup {
            ContentView(
                caveID: caveAssembler.store.immersiveSpaceID,
                mountainID: mountainAssembler.store.immersiveSpaceID
            )
        }

        // Cena imersiva da caverna
        ImmersiveSpace(id: caveAssembler.store.immersiveSpaceID) {
            caveAssembler.makeImmersiveView()
        }
        .immersionStyle(selection: .constant(.full), in: .full)

        // Cena imersiva da montanha
        ImmersiveSpace(id: mountainAssembler.store.immersiveSpaceID) {
            mountainAssembler.makeImmersiveView()
        }
        .immersionStyle(selection: .constant(.full), in: .full)
    }
}
