//
//  UIImageView+Extension.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//

import UIKit.UIImageView
import Kingfisher

extension UIImageView {
    
    func setImage(with url: URL?, isOffline: Bool) {
        let placeholder = UIImage(named: "default")
        self.kf.indicatorType = .activity
        if isOffline {
            self.kf.setImage(with: url, placeholder: placeholder, options: [.onlyFromCache])
        } else {
            self.kf.setImage(with: url, placeholder: placeholder)
        }
    }
    
    func setImageOffline(with url: URL?) {
        self.kf.indicatorType = .activity
        self.kf.setImage(with: url, placeholder: UIImage(named: "default"), options: [.onlyFromCache])
    }
}
