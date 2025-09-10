import SwiftUI
import RealityKit
import ImmersiveContent
import TabletopKit
import ARKit

struct CaveImmersiveView: View {
    let store: CaveImmersiveStore
    let interactor: CaveImmersiveInteractor
    let gameFacade: GameFacade
    
    // Adicionar interações
    // Fazer com que tamanho da mesa seja parametrizado
    init(store: CaveImmersiveStore, interactor: CaveImmersiveInteractor) {
        self.store = store
        self.interactor = interactor
        
        // Não é possível criar Tabletop sem assentos, por isso estão no init do facade
        let seats = [
            Seat(index: 0, position: .init(x: 0, z: -0.5)),
            Seat(index: 1, position: .init(x: 0, z: 0.5))
        ]
        gameFacade = GameFacade(entityRotation: simd_quatf(angle: .pi / 2, axis: [1, 0, 0]), seats: seats, equipments: store.equipments, tableWidth: 2.2, tableDepth: 0.9, cornerRadius: 8)
    }
    
    var body: some View {
        RealityView { content in
            if let immersiveContentEntity = try? await Entity(
                named: Scenes.caveScene, in: ImmersiveContentBundle) {
                content.add(immersiveContentEntity)
                
                if let caveTable = immersiveContentEntity.findEntity(named: "mesa") {
                    gameFacade.attachTo(caveTable)
                } else {
                    print("Entidade 'mesa' não encontrada")
                }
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
