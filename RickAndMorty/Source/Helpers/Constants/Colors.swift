//
//  Colors.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//

import UIKit

enum Colors {

    static let background = UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark 
            ? UIColor.rgba(18, 18, 18) 
            : UIColor.rgba(255, 255, 247)
    }
    
    static let secondaryBackground = UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark 
            ? UIColor.rgba(28, 28, 30) 
            : UIColor.rgba(248, 248, 248, 0.92)
    }
    
    static let cardBackground = UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark 
            ? UIColor.rgba(44, 44, 46) 
            : UIColor.white
    }
    
    static let primaryText = UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark 
            ? UIColor.white 
            : UIColor.black
    }
    
    static let secondaryText = UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark 
            ? UIColor.rgba(174, 174, 178) 
            : UIColor.rgba(142, 142, 147)
    }
    
    static let border = UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark 
            ? UIColor.rgba(58, 58, 60) 
            : UIColor.rgba(239, 239, 244)
    }
    
    static let detailBackground = UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark 
            ? UIColor.rgba(28, 28, 30) 
            : UIColor.rgba(242, 242, 247)
    }
    
    static let filterRow = UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark 
            ? UIColor.rgba(99, 99, 102) 
            : UIColor.rgba(199, 199, 204)
    }
    

    static let purple = UIColor.rgba(88, 86, 214)
    

    @available(*, deprecated, message: "Use background instead")
    static let lightWhite = background
    
    @available(*, deprecated, message: "Use secondaryBackground instead")
    static let lightGray = secondaryBackground
    
    @available(*, deprecated, message: "Use secondaryText instead")
    static let grayTabBar = secondaryText
    
    @available(*, deprecated, message: "Use border instead")
    static let borderLightGray = border
    
    @available(*, deprecated, message: "Use detailBackground instead")
    static let grayDetail = detailBackground
    
    @available(*, deprecated, message: "Use filterRow instead")
    static let rowFilterColor = filterRow
    
    enum Gradient {
        static let midColor = UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark 
                ? UIColor.rgba(52, 120, 106) 
                : UIColor.rgba(216, 245, 240)
        }
        
        static let topColor = UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark 
                ? UIColor.rgba(47, 118, 136) 
                : UIColor.rgba(211, 236, 242)
        }
    }
}

