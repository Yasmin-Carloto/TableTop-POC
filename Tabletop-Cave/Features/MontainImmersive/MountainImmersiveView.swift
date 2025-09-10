import SwiftUI
import RealityKit
import ImmersiveContent

struct MountainImmersiveView: View {
    let store: MountainStore
    let interactor: MountainInteractor
    let gameFacade: GameFacade
    
    init(store: MountainStore, interactor: MountainInteractor) {
        self.store = store
        self.interactor = interactor
        
        // Não é possível criar Tabletop sem assentos, por isso estão no init do facade
        let seats = [
            Seat(index: 0, position: .init(x: 0, z: -0.5)),
            Seat(index: 1, position: .init(x: 0, z: 0.5))
        ]
        gameFacade = GameFacade(entityRotation: simd_quatf(angle: 0, axis: [0, 1, 0]), seats: seats, equipments: store.equipments, tableWidth: 4.608238, tableDepth: 2.8398705, cornerRadius: 0.1)
    }
    
    var body: some View {
        RealityView { content in
            if let immersiveContentEntity = try? await Entity(
                named: Scenes.mountainTopScene, in: ImmersiveContentBundle) {
                content.add(immersiveContentEntity)
            }
            
            if let quadro = content.entities[0].findEntity(named: "tela"),
               let plane = quadro.findEntity(named: "Plane_003") as? ModelEntity {
                gameFacade.attachTo(plane)
            }
        }
        .onAppear {
            interactor.immersiveSpaceDidAppear()
            
            gameFacade.onInteractionStarted = { interaction, game in
                interactor.onTableInteractionStarted(interaction: interaction, game: game)
            }
            
            gameFacade.onInteractionEnded = { interaction, game in
                interactor.onTableInteractionEnded(interaction: interaction, game: game)
            }
        }
        .tabletopGame(gameFacade.getTabletopGame(), parent: gameFacade.getRenderer()) { context in
            gameFacade.createInteraction()
        }
        .task {
            Task{
                await interactor.areAllDataProvidersAuthorized()
            }
        }
        .onDisappear {
            interactor.immersiveSpaceDidDismiss()
        }
    }
}
