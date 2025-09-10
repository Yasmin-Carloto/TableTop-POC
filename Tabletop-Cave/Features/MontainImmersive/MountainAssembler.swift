import SwiftUI
/// Responsável por criar e injetar as dependências em cada View.
@MainActor
struct MountainAssembler {
    // MARK: - Dependências
    let store: MountainStore
    let interactor: MountainInteractor
    let presenter: MountainPresenter

    // MARK: - Inicialização
    init() {
        let store = MountainStore()
        let presenter = MountainPresenter(store: store)
        let interactor = MountainInteractor(presenter: presenter)

        self.store = store
        self.interactor = interactor
        self.presenter = presenter
    }
    /// Retorna a `ImmersiveView` que utiliza a mesma Store
    func makeImmersiveView() -> MountainImmersiveView {
        return MountainImmersiveView(store: store, interactor: interactor)
    }
    func makeMountainView() -> ToogleMountain {
        return ToogleMountain(store: store, interactor: interactor)
    }
}
