//
//  PokeDexView.swift
//  PokemonDexProject
//
//  Created by apprenant84 on 26/11/2026.
//

import SwiftUI

struct PokeDexView: View {
    @State private var vroom = PokedexViewModel()
    
    
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color.darkPurpleBg
                    .ignoresSafeArea()
                VStack{
                    Text("Pokédex")
                        .foregroundStyle(.white)
                        .bold()
                        .font(.largeTitle)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        
                        HStack {
                            ForEach(PokeType.allCases) { type in
                                Button(type.rawValue) {
                                    vroom.filterByType(type: type)
                                }.padding(.horizontal, 14)
                                .padding(.vertical, 8)
                                .foregroundStyle(vroom.isTypeSelected(type: type) ? Color.black : Color.white)
                                .background(vroom.isTypeSelected(type: type) ? Color.poisonBg : Color.poisonBg.opacity(0.4))
                                .cornerRadius(8)
                            }
                            
                        }
                        .padding(.horizontal)
                    }
                    
                    ScrollView {
                        LazyVStack {
                            ForEach(vroom.pokemons){ pokemon in
                                NavigationLink(
                                    destination:
                                        DetailPokemonView(pokem: pokemon )
                                    
                                ){
                                    PokeDetailView(pokem: pokemon)
                                }
                            }
                        }
                    }
                    
                    
                }
            }
        }
        
        
    }
}

#Preview {
    PokeDexView()
}
