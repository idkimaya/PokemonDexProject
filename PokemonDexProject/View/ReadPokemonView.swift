//
//  ReadPokemonView.swift
//  PokemonDexProject
//
//  Created by apprenant84 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct ReadPokemonView: View {
    @Query private var allpokemons : [PokemonModel]
    @State private var yourname = ""
    
    var body: some View {
        
        Text("hello")
        VStack{
            TextField("Nom", text: $yourname)
                .textFieldStyle(.roundedBorder)
            Button("Save"){
//                SavePokemon()
            }
        }
        
        VStack{
            ForEach(allpokemons) { allpoke in
                Text("Hello, les pokemons \(allpoke.nom)")
            }
        }
//         func savePokemon() {
//            if !yourname.isEmpty{
//                let 
//            }
//        }
    }
}

#Preview {
    ReadPokemonView()
}
