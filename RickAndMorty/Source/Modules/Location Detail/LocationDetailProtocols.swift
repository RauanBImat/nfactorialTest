//
//  LocationDetailProtocols.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//  
//

import Foundation

protocol LocationDetailModuleInput {
	var moduleOutput: LocationDetailModuleOutput? { get }
}

protocol LocationDetailModuleOutput: AnyObject {}

protocol LocationDetailViewInput: ViewInput {
    func set(viewModels: [CharacterViewModel])
}

protocol LocationDetailViewOutput: AnyObject {
    func viewDidLoad(with residents: [String])
}

protocol LocationDetailInteractorInput: AnyObject {
    func reload(by residents: [String])
}

protocol LocationDetailInteractorOutput: InteractorOutput {
    func didLoad(with residents: [Character])
}

protocol LocationDetailRouterInput: AnyObject {}
