//
//  EpisodeDetailProtocols.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//  
//

import Foundation

protocol EpisodeDetailModuleInput {
	var moduleOutput: EpisodeDetailModuleOutput? { get }
}

protocol EpisodeDetailModuleOutput: AnyObject {}

protocol EpisodeDetailViewInput: ViewInput {
    func set(viewModels: [CharacterViewModel])
}

protocol EpisodeDetailViewOutput: AnyObject {
    func viewDidLoad(with characters: [String])
}

protocol EpisodeDetailInteractorInput: AnyObject {
    func reload(by characters: [String])
}

protocol EpisodeDetailInteractorOutput: InteractorOutput {
    func didLoad(with characters: [Character])
}

protocol EpisodeDetailRouterInput: AnyObject {}
