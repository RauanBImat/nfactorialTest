//
//  Info.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//

import Foundation

struct Info: Decodable {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}
