//
//  PokeDexView.swift
//  PokemonDexProject
//
//  Created by apprenant84 on 26/11/2026.
//

import SwiftUI
import SwiftData

struct PokeDexView: View {
    @State private var vroom = PokedexViewModel()
    @State private var selectedPokemon: Pokemon? = nil // c'est pour la sheet modal
    @Query private var allpokemons : [PokemonModel]
    
    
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
                                    .foregroundStyle(vroom.isTypeSelected(type: type) ? Color.white : Color.white)
                                    .bold()
                                    .background(vroom.isTypeSelected(type: type) ? type.bgColor : type.bgColor.mix(with: .black, by: 0.4))
                                    .cornerRadius(9)
                            }
                            
                        }
                        .padding()
                    } //scroll view filtre
                    
                    
                    if vroom.pokemons.isEmpty {
                        VStack{
                            Text("Aucun pokémon de ces types: ")
                                .foregroundStyle(.white)
                            ForEach(vroom.selectedTypes) { type in
                                        Text(type.rawValue)
                                            .font(.subheadline)
                                            .bold()
                                            .foregroundStyle(.white)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 6)
                                            .background(type.bgColor, in: RoundedRectangle(cornerRadius: 8))
                                    }

                        }//                        ContentUnavailableView("Aucun Pokémon", systemImage: "magnifyingglass", description: Text("Il n'existe aucun Pokémon avec ces types"))
//                            .foregroundStyle(.white)
//                        Spacer()
                    } else {
                        
                        ScrollView {
                            LazyVStack {
                                ForEach(vroom.pokemons) { pokemon in
                                    Button {
                                        selectedPokemon = pokemon // c'est au clic on retient le pokémon touché
                                    } label: {
                                        PokeDetailView(pokem: pokemon)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }
                }
                .fullScreenCover(item: $selectedPokemon) { pokemon in
                    DetailPokemonView(pokem: pokemon)
                }
                //dès que la variable contient un pokémon la sheet s'ouvre avec la page detail et le Binding est obligatoire car la sheet a besoin de pouvoir modifier la variable
                
            }
        }
        
        
    }
}

#Preview {
    PokeDexView()
}
