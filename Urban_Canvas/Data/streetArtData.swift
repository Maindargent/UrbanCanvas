//
//  streetArtData.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 01/07/2026.
//

import Foundation

struct StreetArt: Identifiable, Hashable {
    var id = UUID()
    var name: String
    var image: String
    var city: String
    var adress: String
    var latitude: Double
    var longitude: Double
    var type: ArtType
    var condition: String
    var date: String
    var auteur: String
    var description: String
}
enum ArtType: String, CaseIterable {
    case tous = "Tous"
    case invaders = "Invaders"
    case mosaiques = "Mosaïques"
    case mural = "Mural"
    case stencil = "Stencil"
    case calligraphie = "Calligraphie"
}
var streetArts = [
    StreetArt(name: "Le phare", image: "https://streetart.media/8/8192b2a4-43fa-40bd-bccd-22c97d390e9f/orig.jpg", city: "Marseille", adress: "Samatan, 13007 Marseille, France", latitude: 43.2849, longitude: 5.3618, type: .stencil, condition: "Good", date: "29/05/2025", auteur: "Banksy", description: "I Want to Be What You Saw in Me est une œuvre de [Banksy](https://fr.wikipedia.org/wiki/Banksy) qui explore avec délicatesse les thèmes de l'amour, de l'identité et du regard que les autres portent sur nous. À travers une mise en scène à la fois simple et profondément émotive, l'artiste interroge notre désir d'être à la hauteur de l'image idéale que ceux qui nous aiment perçoivent en nous."),
    StreetArt(name: "La sentinelle de la corniche", image: "https://streetartcities.com/media/8/8a229777-88d6-48c0-aeeb-a9983d8e3e6d/orig.jpg", city: "Marseille", adress: "82 Cor Président John Fitzgerald Kennedy, 13007 Marseille, France", latitude: 43.2869, longitude: 5.3539, type: .mural, condition: "Good", date: "11/06/2024", auteur: "Mahn Kloix", description: "Mahn Kloix is an artist whose talent has been shining in public spaces for over 10 years, creating monumental frescoes that capture attention and provoke reflection. His work is not only an artistic expression, but also a genuine social commitment. Throughout his career, he has collaborated with prestigious associations and NGOs such as Amnesty International in Paris, SOS Méditerranée and Médecins du Monde in Marseille, to raise awareness and convey strong messages through his works."),
    StreetArt(name: "Les escaliers de la corniche", image: "https://streetart.media/d/d5b153ac-d6b7-4627-b6d0-3a057d54b48c/orig.jpg", city: "Marseille", adress: "325 Mnt de la Napoule, 13007 Marseille, France", latitude: 43.2815, longitude: 5.3508, type: .mosaiques, condition: "Good", date: "20/06/2023", auteur: "Nitram Joke", description: "Né en 1987, JOKE est un artiste calligraphe et muraliste basé à Marseille. L'artiste a toujours placé la calligraphie au centre de ses recherches, jouant avec les mouvements, les structures, les significations pour les revisiter et les exploiter comme pure matière."),
    StreetArt(
        name: "Chloé", image: "https://www.lafriche.org/app/uploads/2020/09/STREET-ART_mahnkloix-1024x1028.jpg", city: "Marseille", adress: "Friche Belle de Mai, 41 Rue Jobin, 13003 Marseille, France", latitude: 43.3096, longitude: 5.3903, type: .mural, condition: "Good",
        date: "02/12/2020", auteur: "Mahn Kloix", description: "Portrait de Chloé, célèbre skateboardeuse marseillaise, réalisé au-dessus du skatepark de la Friche Belle de Mai."),
    StreetArt(
        name: "Hommage à Cédric Herrou", image: "https://street-art-avenue.com/wp-content/uploads/2019/12/MKloix_Herrou_4-533x800.jpg", city: "Marseille",adress: "30 Rue Pastoret, 13006 Marseille", latitude: 43.29349, longitude: 5.38381, type: .invaders, condition: "Good", date: "24/08/2020", auteur: "Mahn Kloix", description: "Portrait rendant hommage à Cédric Herrou, figure de la solidarité envers les migrants."),
    StreetArt(
        name: "Looking for her future", image: "https://www.mahn.fr/wp-content/uploads/2018-Looking-for-her-futur-Bombe-Marseille-Marche-aux-Puces-©-Mahn-Kloix_front-23-scaled.jpg", city: "Marseille",
        adress: "83 Rue Félix Pyat", latitude: 43.31687, longitude: 5.37397, type: .mosaiques,
        condition: "Dusty", date: "02/03/2018", auteur: "Mahn Kloix", description: "Portrait monumental représentant une jeune femme regardant vers l'horizon, évoquant l'espoir et l'avenir."),
    StreetArt(
        name: "Fragment de voyage #22", image: "https://www.mahn.fr/wp-content/uploads/2022-07_Fragment-de-Voyages-22-Marseille-©Mahn-Kloix_IMG_4041-2_3-scaled.jpg", city: "Marseille", adress: "25 Rue Saint-Bazile 13001 Marseille", latitude: 43.2976, longitude: 5.3868, type: .calligraphie, condition: "Good", date: "23/05/2023", auteur: "Mahn Kloix", description: "Œuvre de la série 'Fragment de voyage', inspirée des rencontres et des histoires croisées durant les déplacements de l'artiste."),
    StreetArt(
        name: "Avenir", image: "https://street-art-avenue.com/wp-content/uploads/2018/05/MKloix_6.jpg", city: "Marseille", adress: "3 Rue des 3 Frères Barthélémy, 13006 Marseille", latitude: 43.29188, longitude: 5.38147, type: .stencil, condition: "replace", date: "21/06/2018", auteur: "Mahn Kloix", description: "Le Street Art Fest #3 organisé mi-mai au Cours Julien et dans les rues adjacentes a été l’occasion de remettre à l’honneur ce quartier emblématique du graffiti marseillais, et qui garde tout son intérêt malgré l’amicale concurrence du Panier. On n’y compte plus les collages et pochoirs de Mahn Kloix, un « habitué » du Cours Ju, où se trouve aussi l’Atelier 72, collectif au sein duquel il travaille depuis son installation à Marseille."),
    StreetArt(name: "Megabeille", image: "https://streetart.media/8/8e0eea43-e0b9-4f30-b9e8-ca5dfac2834e/orig.jpg", city: "Marseille", adress: "51 CV de l' Argile, 13010 Marseille, France", latitude: 43.27873, longitude: 5.41712, type: .invaders, condition: "Good", date: "19/06/23", auteur: "Noyps", description: "C’est en mai 2021 que cette création d’Artlambik voit le jour. Elle se situe au-dessus de l’autoroute, dans le quartier village de Menpenti, à deux pas du parc du 26e centenaire. Elle intervient dans un contexte post confinements et interpelle le spectateur sur une thématique contemporaine urgente : la sauvegarde de la biodiversité."),
    StreetArt(name: "Ruins to riches", image: "https://streetartcities.com/media/5/56793fc8-4005-4f70-a4c5-a6480a0df83d/orig.jpg", city: "Marseille", adress: "285 Rue Jobin, 13003 Marseille, France", latitude: 43.3107, longitude: 5.3924, type: .calligraphie, condition: "Good", date: "17/06/2023", auteur: "Nomad Clan", description: "The giant corner mural tells the story of Marseille, in particular the area of La Belle De Mai, painted on the old tobacco factory that was once an economic pillar supporting the local community, it is now a thriving creative hub named La Belle Friche, complete with art studios, skate park, theatre etc."),
    StreetArt(name: "Invaders 51", image: "https://madeinmarseille.net/actualites-marseille/2020/09/pastis-invader-space-mosaique.jpg", city: "Marseille", adress: "62 Corniche du Président John Fitzgerald Kennedy, 13007 Marseille, France", latitude: 43.28062, longitude: 5.35591, type: .invaders, condition: "Good", date: "02/02/2021", auteur: "Invaders", description: "Invader est un artiste Français né dans les années 70. Il a étudié à l’école des beaux-arts à Paris et s’est spécialisé dans la mosaïque urbaine. Sa première mosaïque est posée dans le quartier de la Bastille à Paris en 1996 c’est un Space Invader, qu’il a surnommé « l’éclaireur », mais c’est que 2 ans plus tard que la l’invasion va véritablement commencer.")
]
enum ViewMode {
    case list
    case map
}
