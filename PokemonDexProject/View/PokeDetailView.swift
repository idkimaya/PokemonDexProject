//
//  PokeDetailView.swift
//  PokemonDexProject
//
//  Created by apprenant84 on 26/11/2026.
//

import SwiftUI

struct PokeDetailView: View {
    let pokem: Pokemon
    
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: (18))
                .fill(pokem.types.first!.bgColor.mix(with: .black, by: 0.2))
            
            
            
            HStack{
                VStack(alignment: .leading){
                    Text(pokem.nom)
                        .foregroundStyle(.white)
                        .bold()
                        .font(.title)
                    
                    HStack(alignment: .center){
                        ForEach(pokem.types) { type in
                            Text(type.rawValue)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 3)
                                .background(type.bgColor)
                                .cornerRadius(6)
                                .foregroundStyle(.white)
                                .bold()
                        }
                    }
                }
                Spacer()
                
                AsyncImage(url:
                            URL(string: pokem.img)
                ){ image in
                    image.resizable()
                }
                placeholder: {
                    ProgressView()
                }
                .frame(width: 125, height: 125)
                .shadow(radius: 20)
            }
            
            .padding(.leading)
            .padding(.horizontal, 8)
        }.frame(height: 150)
            
        
    }
}

#Preview {
    PokeDetailView(pokem: allPokemon[1])
}
