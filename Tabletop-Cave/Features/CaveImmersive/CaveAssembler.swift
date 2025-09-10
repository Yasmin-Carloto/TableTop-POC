import SwiftUI
/// Responsável por criar e injetar as dependências em cada View.
@MainActor
struct CaveAssembler {
    // MARK: - Dependências
    let store: CaveImmersiveStore
    let interactor: CaveImmersiveInteractor
    let presenter: CaveImmersivePresenter

    // MARK: - Inicialização
    init() {
        let store = CaveImmersiveStore()
        let presenter = CaveImmersivePresenter(store: store)
        let interactor = CaveImmersiveInteractor(presenter: presenter)

        self.store = store
        self.interactor = interactor
        self.presenter = presenter
    }

    // MARK: - Factory Methods (retornam as Views injetadas)

    /// Retorna a `ContentView` com seu Interactor e Presenter configurados
    func makeCaveView() -> CaveView {
        return CaveView(store: store, interactor: interactor)
    }

    /// Retorna a `ImmersiveView` que utiliza a mesma Store
    func makeImmersiveView() -> CaveImmersiveView {
        return CaveImmersiveView(store: store, interactor: interactor)
    }
}
