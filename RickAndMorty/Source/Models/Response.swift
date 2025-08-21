//
//  Response.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//

import Foundation

struct Response<T: Decodable>: Decodable {
    let info: Info
    let results: [T]
}
