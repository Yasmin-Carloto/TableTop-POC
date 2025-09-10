import SwiftUI

struct ToggleImmersiveSpaceButton: View {
    @Environment(\.openImmersiveSpace) private var openImmersiveSpace
    @Environment(\.dismissImmersiveSpace) private var dismissImmersiveSpace

    let store: CaveImmersiveStore
    let interactor: CaveImmersiveInteractor

    var body: some View {
        Button {
            Task {
                await toggleImmersive()
            }
        } label: {
            Text(store.buttonTitle)
        }
        .disabled(store.buttonDisabled)
        .animation(.none, value: store.buttonDisabled)
        .fontWeight(.semibold)
    }

    @MainActor
    private func toggleImmersive() async {
        await interactor.toogleImmersiveSpace(open: openImmersiveSpace,
                                              dismiss: dismissImmersiveSpace)
    }
}
