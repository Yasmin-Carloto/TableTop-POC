import SwiftUI

struct CaveView: View {
    let store: CaveImmersiveStore
    let interactor: CaveImmersiveInteractor

    var body: some View {
        VStack {
            ToggleImmersiveSpaceButton(store: store, interactor: interactor)
        }
        .padding()
    }
}

#Preview {
    let store = CaveImmersiveStore()
    let presenter = CaveImmersivePresenter(store: store)
    let interactor = CaveImmersiveInteractor(presenter: presenter)

    NavigationStack {
        CaveView(store: store, interactor: interactor)
    }
}
