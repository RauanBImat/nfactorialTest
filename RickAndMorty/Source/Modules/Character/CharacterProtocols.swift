//
//  CharacterProtocols.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//  
//

import Foundation

protocol CharacterModuleInput {
	var moduleOutput: CharacterModuleOutput? { get }
}

protocol CharacterModuleOutput: AnyObject {}

protocol CharacterViewInput: ViewInput {
    func set(viewModels: [CharacterViewModel], isOffline: Bool)
}

protocol CharacterViewOutput: AnyObject {
    func viewDidLoad()
    func searchBarTextDidEndEditing(with searchText: String, and filter: Filter)
    func searchBarCancelButtonClicked()
    func willDisplay(at index: Int)
    func onFilterButtonTap(with filter: Filter)
    func didFilterTapped(with filter: Filter)
    func onCellTap(with viewModel: CharacterViewModel)
}

protocol CharacterInteractorInput: InteractorInput {
    func reload(withParams params: CharacterURLParameters)
}

protocol CharacterInteractorOutput: InteractorOutput {
    func didLoad(with characters: [Character], loadType: LoadingDataType, count: Int, isOffline: Bool)
}

protocol CharacterRouterInput: AnyObject {
    func showDetail(with viewModel: CharacterViewModel)
    func showFilter(with filter: Filter)
}
