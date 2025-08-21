//
//  Errorable.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//

import Foundation

protocol Errorable {
    func didError()
    func didError(with error: Error)
}

extension Errorable {
    func didError(with error: Error) {}
    func didError() {}
}
