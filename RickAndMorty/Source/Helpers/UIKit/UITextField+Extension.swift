//
//  UITextField+Extension.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//

import UIKit

class PickerTextField: UITextField {
    override func canPerformAction(_ action: Selector, withSender sender: Any?) -> Bool {
        if action == #selector(UIResponderStandardEditActions.paste(_:)) {
            return false
        }
        return super.canPerformAction(action, withSender: sender)
    }
}

