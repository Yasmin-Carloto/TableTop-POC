import SwiftUI
import _TabletopKit_RealityKit
import RealityFoundation
import ImmersiveContent

/// Store responsável por manter o estado (snapshot)
@MainActor
@Observable
class CaveImmersiveStore {
    /// Identificador do ImmersiveSpace
    let immersiveSpaceID: String = "CaveImmersiveSpace"
    /// Estado atual do ImmersiveSpace
    var immersiveSpaceState: ImmersiveSpaceState = .closed

    var buttonTitle: String = "Entrar na Cave"
    var buttonDisabled: Bool = false
    
    private let redCubeEntity = try! Entity.load(named: Objects.red_cube, in: ImmersiveContentBundle)
    private let purpleCubeEntity = try! Entity.load(named: Objects.purple_cube, in: ImmersiveContentBundle)
    private let greenCubeEntity = try! Entity.load(named: Objects.green_cube, in: ImmersiveContentBundle)
    private let yellowCubeEntity = try! Entity.load(named: Objects.yellow_cube, in: ImmersiveContentBundle)
    private let tileEntity = try! Entity.load(named: Objects.tile, in: ImmersiveContentBundle)
    
    var redCube: any EntityEquipment
    private var purpleCube: any EntityEquipment
    private var greenCube: any EntityEquipment
    private var yellowCube: any EntityEquipment
    private var tile: any EntityEquipment

    var equipments: [any EntityEquipment] = []

    init() {
        redCubeEntity.scale = SIMD3<Float>(repeating: 0.2)
        purpleCubeEntity.scale = SIMD3<Float>(repeating: 0.2)
        greenCubeEntity.scale = SIMD3<Float>(repeating: 0.2)
        yellowCubeEntity.scale = SIMD3<Float>(repeating: 0.2)
        tileEntity.scale = .init(repeating: 0.1)
        
        redCube = Token(index: 1, position: .init(position: .init(x: -0.2, z: 0), rotation: .zero), entity: redCubeEntity, parentId: .tile(12))
        purpleCube = Token(index: 2, position: .init(position: .init(x: 0.6, z: 0), rotation: .zero), entity: purpleCubeEntity, parentId: .tableCave(0))
        greenCube = Token(index: 3, position: .init(position: .init(x: 0.4, z: -0.2), rotation: .zero), entity: greenCubeEntity, parentId: .tableCave(0))
        yellowCube = Token(index: 4, position: .init(position: .init(x: 0.8, z: 0.2), rotation: .zero), entity: yellowCubeEntity, parentId: .tableCave(0))
        tile = Tile(index: 12, position: .init(position: .init(x: -0.6, z: 0), rotation: .zero), entity: tileEntity)
        
        equipments = [redCube, purpleCube, greenCube, yellowCube, tile]
    }
}
