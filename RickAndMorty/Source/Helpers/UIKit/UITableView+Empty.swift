//
//  UITableView+Empty.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//

import Foundation
import UIKit

extension UITableView {
    func setEmptyMessage(message: String) {
        let messageLabel = UILabel(frame: CGRect(x: 0, y: 0, width:  UIScreen.main.bounds.size.width, height: UIScreen.main.bounds.size.height))
        messageLabel.text = message
        messageLabel.textColor = .gray
        messageLabel.numberOfLines = 0
        messageLabel.textAlignment = .center
        messageLabel.font = Font.defaultFont(ofSize: Font.Size.twentyEight, weight: .regular)
        messageLabel.sizeToFit()
        self.separatorStyle = .none
        
        self.backgroundView = messageLabel
    }
    
    func restore() {
        self.backgroundView = nil
        self.separatorStyle = .singleLine
    }
}
