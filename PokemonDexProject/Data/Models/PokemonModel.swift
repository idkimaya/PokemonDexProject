//
//  PokemonModel.swift
//  PokemonDexProject
//
//  Created by apprenant84 on 30/11/2026.
//

import Foundation
import SwiftData


@Model
final class PokemonModel {
    var nom: String
    var height: Int
    var weight: Double
    var des: String
    var img: String
    
    init(nom: String, height: Int, weight: Double, des: String, img: String) {
        self.nom = nom
        self.height = height
        self.weight = weight
        self.des = des
        self.img = img
    }
}
