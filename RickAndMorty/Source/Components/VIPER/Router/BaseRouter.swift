//
//  BaseRouter.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//

import UIKit

class BaseRouter {
    lazy var transition = PanelTransition()
    var moduleDependencies: ModuleDependencies?
    
    var navigationControllerProvider: (() -> UINavigationController?)?
    var navigationController: UINavigationController? {
        self.navigationControllerProvider?()
    }
    
    var viewControllerProvider: (() -> UIViewController?)?
    var viewController: UIViewController? {
        self.viewControllerProvider?()
    }
}
