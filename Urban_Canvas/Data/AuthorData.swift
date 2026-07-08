//
//  AuthorData.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 06/07/2026.
//

import Foundation

struct Author: Identifiable, Hashable {
    var id = UUID()
    var name: String
    var image: String
    var age: String
    var nationality: String
    var style: ArtType
    var webSite: String
}

var Authors = [
    Author(name: "Banksy", image: "https://www.deodato.fr/media/wysiwyg/Ritratti-artisti/Banksy.jpg", age: "53", nationality: "NC", style: .mural, webSite: "https://street-art-avenue.com/biographie-banksy-street-art"),
    Author(name: "Mahn Kloix", image: "https://humanitiesartsandsociety.org/wp-content/uploads/2020/07/image-1.jpg", age: "45", nationality: "France", style: .mural, webSite: "https://www.mahn.fr"),
    Author(name: "Nitram Joke", image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTop3mPkMZp_sZqJZr-3wDBI1Z580gInIFTkxl60o48HBviTVy5GWcA_Zxf&s=10", age: "33", nationality: "France", style: .mosaiques, webSite: "https://www.carredartistes.com/fr-fr/nitram-joke-m-21382.htm"),
    Author(name: "Noyps", image: "https://artlambik.com/wp-content/uploads/2022/04/IMG-3019-768x1024.jpg", age: "38", nationality: "France", style: .stencil, webSite: "https://www.noyps.com"),
    Author(name: "Nomad Clan", image: "https://1xrun.com/cdn/shop/collections/Untitled-1_8871b186-b2df-4c13-ae8a-5bcd99b2b782.jpg?v=1687889654&width=750", age: "28 et 34", nationality: "Angleterre", style: .calligraphie, webSite: "https://www.nomadclan.co.uk"),
    Author(name: "Invaders", image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGOeUo2dvaSr_3SEli83GUgcGCoHWwiHbU4iJd38WbVMD1ATEaXLZpXhM&s=10", age: "45", nationality: "France", style: .invaders, webSite: "https://www.space-invaders.com/home/")
]
