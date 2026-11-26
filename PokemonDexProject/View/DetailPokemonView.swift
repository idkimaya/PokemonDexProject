//
//  DetailPokemonView.swift
//  PokemonDexProject
//
//  Created by apprenant84 on 26/11/2026.
//

import SwiftUI

struct DetailPokemonView: View {
    let pokem : Pokemon
    
    var body: some View {
        
        VStack{
            
            Text(pokem.nom)
            AsyncImage(url: URL(string: pokem.img))
            { image in
                image.resizable()
            }
            placeholder: {
                ProgressView()
            }
                .frame(width: 250, height: 250)
                
        }
        
       
    }
}

#Preview {
    DetailPokemonView(pokem: allPokemon[1])
}
