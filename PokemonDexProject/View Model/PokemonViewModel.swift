//
//  PokemonViewModel.swift
//  PokemonDexProject
//
//  Created by apprenant84 on 26/11/2026.
//

import Foundation


@Observable
final class PokedexViewModel {
    // ici se trouve toute la logique de PokedexView
    
    // O. récupération des données <- Base de données
    
    // 1. présente les éléments observés par la vue pour leur affichage
    var pokemons: [Pokemon] = allPokemon
    
    private var selectedTypes: [PokeType] = [] // encapsulation
   
    //private var selectedTypesSet: Set<PokemonType> = [] // Set : collection de valeur unique, sans ordre d'insertion
    
    // 2. méthodes de modification/traitement des données
    func filterByType(type: PokeType){
        if selectedTypes.contains(type) {
            selectedTypes.remove(at: selectedTypes.firstIndex(of: type)!)
        }
        else {
            selectedTypes.append(type)
        }
        
        if selectedTypes.isEmpty {
            pokemons = allPokemon
        } else {
            var filtredPokemons: [Pokemon] = []
            for pokemon in allPokemon {
                if pokemon.types.contains(selectedTypes) {
                    filtredPokemons.append(pokemon)
                }
            }
            pokemons = filtredPokemons
        }
    }
    
    func isTypeSelected(type: PokeType) -> Bool {
        return selectedTypes.contains(type)
    }
    
    func isColorSelected(color: PokeType){
        
    }
    
    /*
    // Mauvaise approche !
    // Pas de UI dans la logique des ViewModel
    func getTypeSelectedColor(type: PokemonType) -> Color {
        return selectedTypes.contains(type) ? Color.brown : Color.blue
    }
    */
}
