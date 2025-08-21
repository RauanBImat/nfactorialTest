//
//  FilterHeader.swift
//  RickAndMorty
//
//  Created by Rauan on 21.08.2025.
//

import UIKit

final class FilterHeader: BaseUITableViewHeaderFooterView {
    
    private let label: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = Colors.secondaryText
        label.font = Font.defaultFont(ofSize: Font.Size.fithteen, weight: .regular)
        
        var paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineHeightMultiple = 1.01
        label.attributedText = NSMutableAttributedString(string: "", attributes: [.kern: -0.24, .paragraphStyle: paragraphStyle])
        return label
    }()
    
    override func setupView() {
        contentView.addSubview(label)
        setupUI()
    }
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        
        if traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
            updateColorsForCurrentTheme()
        }
    }
    
    private func updateColorsForCurrentTheme() {
        label.textColor = Colors.secondaryText
    }
}
    //MARK: - UI
extension FilterHeader {
    private func setupUI() {
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16.0),
            label.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -9.5)
        ])
    }
    //MARK: - Update
    func update(someText text: String) {
        label.text = text
    }
}
