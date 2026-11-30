//
//  PokemonDexProjectApp.swift
//  PokemonDexProject
//
//  Created by apprenant84 on 26/11/2026.
//

import SwiftUI
import SwiftData

@main
struct PokemonDexProjectApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: PokemonModel.self)
        //intéragire avec la bdd du tel
        //tt le view vons avoir acce a container car on est dans main
    }
}
