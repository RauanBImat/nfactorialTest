//
//  BaseViewController.swift
//  RickAndMorty
//
//  Created by Rauan on 13.12.2021.
//
import UIKit

class BaseViewController: UIViewController, ThemeManagerDelegate {
    
    var collectionView: UICollectionView
    
    lazy var activityIndicator: UIActivityIndicatorView = {
        let activity = UIActivityIndicatorView(style: .medium)
        activity.hidesWhenStopped = true
        activity.color = Colors.primaryText
        activity.translatesAutoresizingMaskIntoConstraints = false
        return activity
    }()
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        let layout = UICollectionViewFlowLayout()
        self.collectionView = UICollectionView.init(frame: .zero, collectionViewLayout: layout)
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    public override func viewDidLoad() {
        super.viewDidLoad()
        self.setupUI()
        ThemeManager.shared.addDelegate(self)
    }
    
    deinit {
        ThemeManager.shared.removeDelegate(self)
    }

    func setupUI() {
        view.backgroundColor = Colors.background
        setupCollectionView()
    }
    
    func setupCollectionView() {}
}
//MARK: - activityIndicator
extension BaseViewController {
    func stopActivityIndicator() {
        activityIndicator.stopAnimating()
    }

    func startActivityIndicator() {
        activityIndicator.startAnimating()
    }
}
//MARK: - UICollectionViewDelegate
extension BaseViewController: UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, didHighlightItemAt indexPath: IndexPath) {
        if let cell = collectionView.cellForItem(at: indexPath) {
            UIView.animate(withDuration: 1, delay: .zero, usingSpringWithDamping: 1, initialSpringVelocity: 0.5, options: .curveEaseOut) {
                cell.transform = CGAffineTransform(scaleX: 0.92, y: 0.92)
            }
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didUnhighlightItemAt indexPath: IndexPath) {
        if let cell = collectionView.cellForItem(at: indexPath) {
            UIView.animate(withDuration: 0.7, delay: .zero, usingSpringWithDamping: 1, initialSpringVelocity: 0.5, options: .curveEaseIn) {
                cell.transform = CGAffineTransform(scaleX: 1, y: 1)
            }
        }
    }
    
    func themeDidChange(_ theme: Theme) {
        updateColorsForCurrentTheme()
    }
    
    func updateColorsForCurrentTheme() {
        view.backgroundColor = Colors.background
        collectionView.backgroundColor = Colors.background
        activityIndicator.color = Colors.primaryText
    }
}
