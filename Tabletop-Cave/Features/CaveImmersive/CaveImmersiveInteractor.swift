import SwiftUI
import ARKit
import TabletopKit

@MainActor
class CaveImmersiveInteractor {
    private let presenter: CaveImmersivePresenter

    init(presenter: CaveImmersivePresenter) {
        self.presenter = presenter
    }

    func toogleImmersiveSpace(open openAction: OpenImmersiveSpaceAction,
                              dismiss dismissAction: DismissImmersiveSpaceAction) async {
        await presenter.toogleImmersiveSpace(open: openAction, dismiss: dismissAction)
    }

    func immersiveSpaceDidAppear() {
        presenter.immersiveSpaceDidAppear()
    }

    func immersiveSpaceDidDismiss() {
        presenter.immersiveSpaceDidDismiss()
    }
    
    func areAllDataProvidersAuthorized() async -> Bool {
        let authorization = await ARKitSession().queryAuthorization(for: [.worldSensing])
        return authorization[.worldSensing] != .denied
    }
    
    func onTableInteractionStarted(interaction: TabletopKit.TabletopInteraction, game: TabletopGame) {
        guard let token = game.equipment(of: Token.self, matching: interaction.value.startingEquipmentID) else { return }

        if #available(visionOS 2.2, *) {
            if token.id.rawValue == 1 {
                interaction.setConfiguration(
                    .init(allowedDestinations:
                            .restricted(game.equipment(of: Tile.self).map(\.id))
                    )
                )
            }
        }
    }
    
    func onTableInteractionEnded(interaction: TabletopKit.TabletopInteraction, game: TabletopGame) {
        let equipment = interaction.value.startingEquipmentID
        let destinationPose = interaction.value.proposedDestination?.pose
        
        if equipment.rawValue == 1 {
            interaction.addAction(.moveEquipment(matching: equipment,
                                                 childOf: .tile(12),
                                                 pose: destinationPose))
            
            if interaction.value.startingEquipmentID == .tableCave(0) {
                let tablePose = interaction.value.proposedDestination?.pose
                interaction.addAction(.moveEquipment(matching: .tile(12),
                                                     childOf: .tile(12),
                                                    pose: tablePose))
            }
        } else {
            if interaction.value.proposedDestination?.equipmentID == .tableCave(0){
                interaction.addAction(.moveEquipment(matching: equipment,
                                                     childOf: .tableCave(0),
                                                     pose: destinationPose))
            }
        }
    }
}
