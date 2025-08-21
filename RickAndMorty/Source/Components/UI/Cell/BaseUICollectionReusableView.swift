//
//  BaseUICollectionReusableView.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//

import UIKit

class BaseUICollectionReusableView: UICollectionReusableView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupView() {}
}
