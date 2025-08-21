//
//  UILabel+Extension.swift
//  RickAndMorty
//
//  Created by Rauan on 21.08.2025.
//

import UIKit.UILabel

class TopAlignedLabel: UILabel {
  override func drawText(in rect: CGRect) {
    let textRect = super.textRect(forBounds: bounds, limitedToNumberOfLines: numberOfLines)
    super.drawText(in: textRect)
  }
}
