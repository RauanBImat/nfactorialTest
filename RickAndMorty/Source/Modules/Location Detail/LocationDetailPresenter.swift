//
//  LocationDetailPresenter.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//  
//

import Foundation

final class LocationDetailPresenter {
	weak var view: LocationDetailViewInput?
    weak var moduleOutput: LocationDetailModuleOutput?
    private var residents: [Character] = []
    
	private let router: LocationDetailRouterInput
	private let interactor: LocationDetailInteractorInput
    
    init(router: LocationDetailRouterInput, interactor: LocationDetailInteractorInput) {
        self.router = router
        self.interactor = interactor
    }
}

extension LocationDetailPresenter: LocationDetailModuleInput {}

extension LocationDetailPresenter: LocationDetailViewOutput {
    func viewDidLoad(with residents: [String]) {
        view?.startActivityIndicator()
        interactor.reload(by: residents)
    }
}

extension LocationDetailPresenter: LocationDetailInteractorOutput {
    func didLoad(with residents: [Character]) {
        let viewModels: [CharacterViewModel] = CharacterPresenter.makeViewModels(residents.sorted {$0.id < $1.id })
        DispatchQueue.main.async {
            self.view?.stopActivityIndicator()
        }
        view?.set(viewModels: viewModels)
    }
    
    func didError(with error: Error) {
        print(error)
        DispatchQueue.main.async {
            self.view?.stopActivityIndicator()
        }
        view?.didError()
    }
}
