//
//  PokemonData.swift
//  PokemonDexProject
//
//  Created by apprenant84 on 26/11/2026.
//

import Foundation


struct Pokemon: Identifiable {
    var id = UUID()
    let nom: String
    let height: Int
    let weight: Double
    var des: String
    var img: String
    var types: [PokeType]
}


let allPokemon: [Pokemon] = [
    Pokemon(nom: "Bulbizarre", height: 70, weight: 6.9, des: "Il porte dès la naissance une graine sur son dos qui grandit au fil du temps. Elle absorbe les rayons du soleil pour lui fournir l'énergie nécessaire à sa croissance.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/1.png", types: [.plante, .poison]),

    Pokemon(nom: "Salamèche", height: 60, weight: 8.5, des: "La flamme au bout de sa queue reflète sa santé et ses émotions. Elle brûle faiblement s'il est fatigué, mais devient vive et intense lorsqu'il est en pleine forme ou en colère.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/4.png", types: [.feu]),

    Pokemon(nom: "Carapuce", height: 50, weight: 9.0, des: "Sa carapace lisse et arrondie réduit la résistance dans l'eau, ce qui lui permet de nager très vite. En cas de danger, il s'y rétracte et projette de puissants jets d'eau.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/7.png", types: [.eau]),

    Pokemon(nom: "Chenipan", height: 30, weight: 2.9, des: "Pour se protéger des prédateurs, il libère une odeur nauséabonde par les antennes rouges sur sa tête. Il dévore d'immenses quantités de feuilles avant d'évoluer.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/10.png", types: [.insecte]),

    Pokemon(nom: "Coconfort", height: 60, weight: 10.0, des: "Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/14.png", types: [.insecte, .poison]),

    Pokemon(nom: "Roucool", height: 30, weight: 1.8, des: "De nature docile, il préfère éviter les combats en battant des ailes pour soulever des nuages de poussière. Son sens de l'orientation infaillible lui permet de toujours retrouver son nid.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/16.png", types: [.normal, .vole]),

    Pokemon(nom: "Rattata", height: 30, weight: 3.5, des: "Vivant et très prudent, il s'adapte à n'importe quel environnement pour survivre. Ses incisives poussent en continu, l'obligeant à ronger des objets durs en permanence.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/19.png", types: [.normal]),

    Pokemon(nom: "Pikachu", height: 40, weight: 6.0, des: "Il stocke de l'électricité dans les poches rouges de ses joues. Lorsqu'il est menacé ou excité, il libère de puissantes décharges électriques.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/25.png", types: [.electrik]),

    Pokemon(nom: "Mélofée", height: 60, weight: 7.5, des: "Très rare et timide, il apparaît surtout les nuits de pleine lune. Il accumule la lumière lunaire dans ses ailes pour pouvoir flotter légèrement dans les airs.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/35.png", types: [.fee]),

    Pokemon(nom: "Goupix", height: 60, weight: 9.9, des: "Il naît avec une seule queue blanche qui se divise en six magnifiques queues flamboyantes à mesure qu'il grandit. Une flamme brûle en permanence au fond de son corps.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/37.png", types: [.feu]),

    Pokemon(nom: "Rondoudou", height: 50, weight: 5.5, des: "Il gonfle ses poumons pour chanter une berceuse douce et envoûtante qui endort quiconque l'écoute. Il gonfle ses joues de colère si son public s'endort avant la fin.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/39.png", types: [.normal, .fee]),

    Pokemon(nom: "Miaouss", height: 40, weight: 4.2, des: "Fasciné par tout ce qui brille, il passe ses nuits à arpenter les rues à la recherche de pièces de monnaie. La pièce dorée sur son front scintille lorsqu'il utilise ses attaques.", img: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/52.png", types: [.normal])
]
