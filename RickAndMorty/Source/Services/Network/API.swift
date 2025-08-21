//
//  API.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//

import Foundation

enum API {
    static let main = "https://rickandmortyapi.com"
    
    enum TypeOf {
        static let characters = "/api/character/"
        static let locations = "/api/location/"
        static let episodes = "/api/episode/"
    }
}
