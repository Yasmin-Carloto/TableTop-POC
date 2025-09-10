//
//  ContentView.swift
//  Tabletop-Cave
//
//  Created by Yasmin Carloto on 03/09/25.
//

import SwiftUI

struct ContentView: View {
    let caveID: String
    let mountainID: String

    @Environment(\.openImmersiveSpace) private var openImmersiveSpace
    @Environment(\.dismissImmersiveSpace) private var dismissImmersiveSpace

    var body: some View {
        VStack(spacing: 20) {
            Text("Escolha o ambiente")
                .font(.title)

//            Button("Entrar na Caverna") {
//                Task {
//                    await openImmersiveSpace(id: caveID)
//                }
//            }
//
//            Button("Entrar na Montanha") {
//                Task {
//                    await openImmersiveSpace(id: mountainID)
//                }
//            }
//
//            Button("Sair do Imersivo") {
//                Task {
//                    await dismissImmersiveSpace()
//                }
//            }
            
            ToogleMountain(store: MountainStore(), interactor: MountainInteractor(presenter: MountainPresenter(store: MountainStore())))
            
            ToggleImmersiveSpaceButton(store: CaveImmersiveStore(), interactor: CaveImmersiveInteractor(presenter: CaveImmersivePresenter(store: CaveImmersiveStore())))
        }
        .padding()
    }
}
