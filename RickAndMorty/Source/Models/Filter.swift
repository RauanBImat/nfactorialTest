//
//  Filter.swift
//  RickAndMorty
//
//  Created by Rauan on 21.08.2025.
//

import Foundation

struct Filter {
    let statusCharacters = ["alive", "dead", "unknown"]
    let genderCharacters = ["female", "male", "genderless", "unknown"]
    var statusIndexPath: IndexPath?
    var genderIndexPath: IndexPath?
}
