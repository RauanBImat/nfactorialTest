//
//  Typealias.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//

import Foundation
//MARK: - For Dependencies
typealias ModuleDependencies = HasDependencies
//MARK: - For VIPER
typealias ViewInput = AnyObject & Errorable & Indicator
typealias InteractorInput = AnyObject & Reloadable
typealias InteractorOutput = AnyObject & Errorable
