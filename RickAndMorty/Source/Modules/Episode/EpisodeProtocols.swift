//
//  EpisodeProtocols.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//  
//

import Foundation

protocol EpisodeModuleInput {
	var moduleOutput: EpisodeModuleOutput? { get }
}

protocol EpisodeModuleOutput: AnyObject {}

protocol EpisodeViewInput: ViewInput {
    func set(viewModels: [EpisodeViewModel])
}

protocol EpisodeViewOutput: AnyObject {
    func viewDidLoad()
    func willDisplay(at index: Int, on section: Int)
    func onRowTap(with viewModel: EpisodeViewModel)
}

protocol EpisodeInteractorInput: InteractorInput {}

protocol EpisodeInteractorOutput: InteractorOutput {
    func didLoad(with episodes: [Episode], loadType: LoadingDataType, count: Int)
}

protocol EpisodeRouterInput: AnyObject {
    func showDetail(with viewModel: EpisodeViewModel)
}
