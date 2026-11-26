//
//  TypePokeData.swift
//  PokemonDexProject
//
//  Created by apprenant84 on 26/11/2026.
//

import Foundation
import SwiftUI


enum PokeType: String, CaseIterable, Identifiable {
    case plante = "Plante"
    case poison = "Poison"
    case feu = "Feu"
    case eau = "Eau"
    case normal = "Normal"
    case vole = "Vol"
    case electrik = "Électrique"
    case insecte = "Insecte"
    case fee = "Fée"
    var id: String {rawValue}
    
    var bgColor: Color {
        switch self {
        case .plante:
            return .planteBg
        case .poison:
            return .poisonBg
        case .fee:
            return .feeBg
        case .normal:
            return .normalBg
        case .eau:
            return .eauBg
        case .electrik:
            return .electrikBg
        case .feu:
            return .feuBg
        case .vole:
            return .volBg
        case .insecte:
            return .insecteBg
        }
    }
}



