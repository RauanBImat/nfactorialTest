//
//  LocationRouter.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//  
//

import UIKit

final class LocationRouter: BaseRouter {}

extension LocationRouter: LocationRouterInput {
    func showDetail(with viewModel: LocationViewModel) {
        guard let moduleDependencies = moduleDependencies else { return }
        let context = LocationDetailContext(moduleDependencies: moduleDependencies, moduleOutput: self)
        let container = LocationDetailContainer.assemble(with: context, withModel: viewModel)
        navigationController?.pushViewController(container.viewController, animated: true)
    }
}

extension LocationRouter: LocationDetailModuleOutput {}
