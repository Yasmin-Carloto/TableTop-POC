import SwiftUI

/// Formata os dados do estado (Store) para exibição na View
@MainActor
@Observable
class CaveImmersivePresenter {
    private var store: CaveImmersiveStore

    init(store: CaveImmersiveStore) {
        self.store = store
        self.updateUI(for: store.immersiveSpaceState)
    }

    private func updateUI(for state: ImmersiveSpaceState) {
        switch state {
        case .open:
            store.buttonTitle = "Sair da Cave"
            store.buttonDisabled = false
            self.store.immersiveSpaceState = .open
        case .closed:
            store.buttonTitle = "Entrar na Cave"
            store.buttonDisabled = false
            self.store.immersiveSpaceState = .closed
        case .inTransition:
            // Se estiver em transição, não permite toques no botão
            store.buttonTitle = (store.immersiveSpaceState == .open) ? "Saindo..." : "Entrando..."
            store.buttonDisabled = true
            self.store.immersiveSpaceState = .inTransition
        }
    }

    func toogleImmersiveSpace(
        open openAction: OpenImmersiveSpaceAction,
        dismiss dismissAction: DismissImmersiveSpaceAction
    ) async {

        switch store.immersiveSpaceState {
        case .open:
            await self.dismissImmersiveSpace(using: dismissAction)
        case .closed:
            await self.openImmersiveSpace(using: openAction)
        case .inTransition:
            break
        }
    }

    private func openImmersiveSpace(using openClosure: OpenImmersiveSpaceAction) async {
        guard store.immersiveSpaceState == .closed else { return }

        store.immersiveSpaceState = .inTransition

        switch await openClosure(id: store.immersiveSpaceID) {
        case .opened:
            break
        case .userCancelled, .error:
            self.updateUI(for: .closed)
        @unknown default:
            self.updateUI(for: .closed)
        }
    }

    private func dismissImmersiveSpace(using dismissClosure: DismissImmersiveSpaceAction) async {
        guard store.immersiveSpaceState == .open else { return }
        store.immersiveSpaceState = .inTransition
        await dismissClosure()
    }

    func immersiveSpaceDidAppear() {
        self.updateUI(for: .open)
    }

    func immersiveSpaceDidDismiss() {
        self.updateUI(for: .closed)
    }
}
