import SwiftUI

struct ToogleMountain: View {
    @Environment(\.openImmersiveSpace) private var openImmersiveSpace
    @Environment(\.dismissImmersiveSpace) private var dismissImmersiveSpace

    let store: MountainStore
    let interactor: MountainInteractor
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
