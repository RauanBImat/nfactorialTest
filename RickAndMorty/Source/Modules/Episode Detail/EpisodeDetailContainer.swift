//
//  EpisodeDetailContainer.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//  
//

import UIKit

final class EpisodeDetailContainer {
    let input: EpisodeDetailModuleInput
	let viewController: UIViewController
	private(set) weak var router: EpisodeDetailRouterInput!

	static func assemble(with context: EpisodeDetailContext, withModel viewModel: EpisodeViewModel) -> EpisodeDetailContainer {
        let router = EpisodeDetailRouter()
        let interactor = EpisodeDetailInteractor(rickAndMortyNetworkService: context.moduleDependencies.rickAndMortyNetworkService,
                                                 reachabilityService: context.moduleDependencies.reachabilityService, persistentProvider: context.moduleDependencies.persistentProvider)
        let presenter = EpisodeDetailPresenter(router: router, interactor: interactor)
        let viewController = EpisodeDetailViewController(output: presenter, viewModel: viewModel)

		presenter.view = viewController
		presenter.moduleOutput = context.moduleOutput

		interactor.output = presenter

        return EpisodeDetailContainer(view: viewController, input: presenter, router: router)
	}

    private init(view: UIViewController, input: EpisodeDetailModuleInput, router: EpisodeDetailRouterInput) {
		self.viewController = view
        self.input = input
		self.router = router
	}
}

struct EpisodeDetailContext {
    let moduleDependencies: ModuleDependencies
	weak var moduleOutput: EpisodeDetailModuleOutput?
}
