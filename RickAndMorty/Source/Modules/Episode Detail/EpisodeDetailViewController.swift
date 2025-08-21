//
//  EpisodeDetailViewController.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//  
//

import UIKit

final class EpisodeDetailViewController: BaseViewController {
	private let output: EpisodeDetailViewOutput
    private let episodeViewModel: EpisodeViewModel
    private var charactersViewModels: [CharacterViewModel] = []
    private lazy var scrollView = UIScrollView()
    private lazy var contentView = UIView()

    private var startLayout: NSLayoutConstraint!

    init(output: EpisodeDetailViewOutput, viewModel: EpisodeViewModel) {
        self.output = output
        self.episodeViewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
	override func viewDidLoad() {
		super.viewDidLoad()
        output.viewDidLoad(with: episodeViewModel.characters)
	}
    
    override func setupUI() {
        super.setupUI()
        navigationItem.largeTitleDisplayMode = .never
        title = episodeViewModel.name
    }
    
    override func setupCollectionView() {
        setupScrollView()
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsVerticalScrollIndicator = false
        collectionView.backgroundColor = Colors.background
        collectionView.register(LocationHeaderDetailView.self)
        collectionView.register(LocationDetailCell.self)
        collectionView.addSubview(activityIndicator)
        
        contentView.addSubview(collectionView)

        NSLayoutConstraint.activate([
            collectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            collectionView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            collectionView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),

            activityIndicator.centerXAnchor.constraint(equalTo: collectionView.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: collectionView.centerYAnchor)
        ])
    }
}

extension EpisodeDetailViewController: EpisodeDetailViewInput {}

extension EpisodeDetailViewController: LocationDetailViewInput {
    func set(viewModels: [CharacterViewModel]) {
        self.charactersViewModels = viewModels
        DispatchQueue.main.async {
            if self.charactersViewModels.isEmpty {
                self.collectionView.setEmptyMessage(message: EpisodeDetailConstants.Strings.emptyMessage)
            } else {
                self.collectionView.restore()
                self.collectionView.reloadData()
            }
        }
    }
    
    func didError() {
        DispatchQueue.main.async {
            if self.charactersViewModels.isEmpty {
                self.collectionView.performBatchUpdates {
                    var indexPaths: [IndexPath] = []
                    for s in 0..<self.collectionView.numberOfSections {
                        for i in 0..<self.collectionView.numberOfItems(inSection: s) {
                            indexPaths.append(IndexPath(row: i, section: s))
                        }
                    }
                    self.collectionView.deleteItems(at: indexPaths)
                } completion: {_ in
                    self.collectionView.setEmptyMessage(message: EpisodeDetailConstants.Strings.emptyMessage)
                }
            }
        }
    }
}

private extension EpisodeDetailViewController {
    func setupScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = false
        view.addSubview(scrollView)
        
        NSLayoutConstraint.activate([
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
        
        startLayout = scrollView.topAnchor.constraint(equalTo: view.topAnchor)
        
        scrollView.addSubview(contentView)
        
        contentView.translatesAutoresizingMaskIntoConstraints = false
        let contentViewHeightAnchor = contentView.heightAnchor.constraint(equalTo: scrollView.heightAnchor)
        NSLayoutConstraint.activate([
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
        ])
        
        contentViewHeightAnchor.priority = .defaultLow
        contentViewHeightAnchor.isActive = true
        
        contentView.backgroundColor = .white
    }
    

}
//MARK: - UICollectionViewDataSource
extension EpisodeDetailViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        charactersViewModels.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueCell(cellType: LocationDetailCell.self, for: indexPath)
        let viewModel = charactersViewModels[indexPath.row]
        cell.update(with: viewModel)
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        let header = collectionView.dequeueSectionHeaderCell(cellType: LocationHeaderDetailView.self, for: indexPath)
        header.update(some: EpisodeDetailConstants.Strings.headerInfo)
        return header
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        if charactersViewModels.isEmpty { return .zero }
        return CGSize(width: 298, height: 25)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        EpisodeDetailConstants.Layout.spacingBottom
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        EpisodeDetailConstants.Layout.minimumInteritemSpacingForSectionAt
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: EpisodeDetailConstants.Layout.spacingTop, left: EpisodeDetailConstants.Layout.spacingLeft, bottom: EpisodeDetailConstants.Layout.spacingBottom, right: EpisodeDetailConstants.Layout.spacingRight)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = itemWidth(for: view.bounds.width, spacing: 10)
        return CGSize(width: width, height: width + EpisodeDetailConstants.Layout.heightCardDescription)
    }

    func itemWidth(for width: CGFloat, spacing: CGFloat) -> CGFloat {
        let totalSpacing: CGFloat = (EpisodeDetailConstants.Layout.itemsInRow * EpisodeDetailConstants.Layout.spacingLeft + (EpisodeDetailConstants.Layout.itemsInRow - 1) * EpisodeDetailConstants.Layout.spacingRight) + EpisodeDetailConstants.Layout.minimumInteritemSpacingForSectionAt - EpisodeDetailConstants.Layout.spacing
        let finalWidth = (width - totalSpacing) / EpisodeDetailConstants.Layout.itemsInRow
        return floor(finalWidth)
    }
    
    // Override BaseViewController animations to disable them
    override func collectionView(_ collectionView: UICollectionView, didHighlightItemAt indexPath: IndexPath) {
        // No animation for episode detail
    }
    
    override func collectionView(_ collectionView: UICollectionView, didUnhighlightItemAt indexPath: IndexPath) {
        // No animation for episode detail
    }
}
