//
//  ThemeManager.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//

import UIKit

enum Theme: String, CaseIterable {
    case light = "light"
    case dark = "dark"
    
    var displayName: String {
        switch self {
        case .light:
            return "Светлая"
        case .dark:
            return "Тёмная"
        }
    }
}

protocol ThemeManagerDelegate: AnyObject {
    func themeDidChange(_ theme: Theme)
}

class ThemeManager {
    static let shared = ThemeManager()
    
    private let userDefaults = UserDefaults.standard
    private let themeKey = "selectedTheme"
    
    private var delegates: [WeakDelegate] = []
    
    var currentTheme: Theme {
        didSet {
            saveTheme()
            notifyDelegates()
            applyTheme()
        }
    }
    
    private init() {
        let savedTheme = userDefaults.string(forKey: themeKey) ?? Theme.light.rawValue
        self.currentTheme = Theme(rawValue: savedTheme) ?? .light
        applyTheme()
    }
    
    func addDelegate(_ delegate: ThemeManagerDelegate) {
        delegates.append(WeakDelegate(delegate))
        cleanupDelegates()
    }
    
    func removeDelegate(_ delegate: ThemeManagerDelegate) {
        delegates.removeAll { $0.delegate === delegate }
    }
    
    private func cleanupDelegates() {
        delegates.removeAll { $0.delegate == nil }
    }
    
    private func notifyDelegates() {
        cleanupDelegates()
        delegates.forEach { $0.delegate?.themeDidChange(currentTheme) }
    }
    
    private func saveTheme() {
        userDefaults.set(currentTheme.rawValue, forKey: themeKey)
    }
    
    private func applyTheme() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            for window in windowScene.windows {
                window.overrideUserInterfaceStyle = currentTheme == .dark ? .dark : .light
            }
        }
    }
}

private class WeakDelegate {
    weak var delegate: ThemeManagerDelegate?
    
    init(_ delegate: ThemeManagerDelegate) {
        self.delegate = delegate
    }
}
