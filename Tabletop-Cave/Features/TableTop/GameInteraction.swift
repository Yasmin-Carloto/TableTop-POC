//
//  GameInteraction.swift
//  NoBorders
//
//  Created by Yasmin Carloto on 08/08/25.
//

import TabletopKit

struct GameInteraction: TabletopInteraction.Delegate {
    let game: TabletopGame
    
    var onStarted: ((TabletopKit.TabletopInteraction, TabletopGame) -> Void)?
    var onUpdated: ((TabletopKit.TabletopInteraction, TabletopGame) -> Void)?
    var onCancelled: ((TabletopKit.TabletopInteraction, TabletopGame) -> Void)?
    var onEnded: ((TabletopKit.TabletopInteraction, TabletopGame) -> Void)?
    
    func update(interaction: TabletopKit.TabletopInteraction) {
        switch interaction.value.phase {
        case .started:
            if(onStarted == nil) {
                print("Aqui deve estar uma implementação padrão para quando a ação for iniciada em algum equipment da table.")
            } else {
                print("started")
                onStarted?(interaction, game)
            }
        case .update:
            if(onUpdated == nil) {
                print("Aqui deve estar uma implementação padrão para quando a ação for atualizada em algum equipment da table.")
            } else {
                onUpdated?(interaction, game)
            }
        case .cancelled:
            if(onCancelled == nil) {
                print("Aqui deve estar uma implementação padrão para quando a ação for cancelada em algum equipment da table.")
            } else {
                onCancelled?(interaction, game)
            }
        case .ended:
            if(onEnded == nil) {
                print("Aqui deve estar uma implementação padrão para quando a ação for finalizada em algum equipment da table.")
            } else {
                onEnded?(interaction, game)
            }
        default:
            break
        }
    }
}
