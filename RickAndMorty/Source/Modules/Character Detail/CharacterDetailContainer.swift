//
//  CharacterDetailContainer.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//  
//

import UIKit

final class CharacterDetailContainer {
	let viewController: UIViewController

    static func assemble(with context: CharacterDetailContext, withModel viewModel: CharacterViewModel) -> CharacterDetailContainer {
        let viewController = CharacterDetailViewController(viewModel: viewModel)
        
        return CharacterDetailContainer(view: viewController)
	}

    private init(view: UIViewController) {
		self.viewController = view
	}
}

struct CharacterDetailContext {
    let moduleDependencies: ModuleDependencies
    weak var moduleOutput: CharacterDetailModuleOutput?
}
