//
//  InstantPanGestureRecognizer.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//

import UIKit

final class InstantPanGestureRecognizer: UIPanGestureRecognizer {
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent) {
        if (self.state == .began) { return }
        super.touchesBegan(touches, with: event)
        self.state = .began
    }
}
