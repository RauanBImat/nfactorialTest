//
//  CharacterDetailViewController.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//  
//

import UIKit

final class CharacterDetailViewController: UIViewController, ThemeManagerDelegate {
    private let characterViewModel: CharacterViewModel
    private lazy var scrollView = UIScrollView()
    private lazy var contentView = UIView()
    private lazy var tableView = UITableView(frame: .zero, style: .grouped)
    private lazy var characterDetailsHeaderView = CharacterDetailsHeaderView()
    
    private lazy var activityIndicator: UIActivityIndicatorView = {
        let activity = UIActivityIndicatorView(style: .medium)
        activity.hidesWhenStopped = true
        activity.color = Colors.primaryText
        activity.translatesAutoresizingMaskIntoConstraints = false
        return activity
    }()

    init(viewModel: CharacterViewModel) {
        self.characterViewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
		super.viewDidLoad()
        setupNavBar()
        setupTableView()
        ThemeManager.shared.addDelegate(self)
	}
    
    deinit {
        ThemeManager.shared.removeDelegate(self)
    }
    
    private func setupNavBar() {
        view.backgroundColor = Colors.background
        navigationItem.largeTitleDisplayMode = .never
        title = characterViewModel.name
    }
}

// Удаляем ненужное расширение протокола
//MARK: - TableView
private extension CharacterDetailViewController {
    private func setupScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = false
        view.addSubview(scrollView)
        
        NSLayoutConstraint.activate([
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
        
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
        
        contentView.backgroundColor = Colors.background
    }
    
    private func setupHeaderView() {
        contentView.addSubview(characterDetailsHeaderView)
        NSLayoutConstraint.activate([
            characterDetailsHeaderView.topAnchor.constraint(equalTo: contentView.topAnchor),
            characterDetailsHeaderView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            characterDetailsHeaderView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor)
        ])
        characterDetailsHeaderView.update(viewModel: characterViewModel)
    }
    
    func setupTableView() {
        setupScrollView()
        setupHeaderView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.delegate = self
        tableView.showsVerticalScrollIndicator = false
        tableView.isUserInteractionEnabled = true
        tableView.backgroundColor = Colors.background
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = .zero
        }
        tableView.sectionFooterHeight = .zero
        
        tableView.register(CharacterDetailViewCell.self)
        tableView.register(EpisodeHeaderSectionView.self)

        contentView.addSubview(tableView)

        NSLayoutConstraint.activate([
            tableView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            tableView.topAnchor.constraint(equalTo: characterDetailsHeaderView.bottomAnchor),
            tableView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
}
//MARK: - UITableViewDataSource
extension CharacterDetailViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        CharacterDetailConstants.Layout.numberOfSections
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return CharacterDetailConstants.Layout.cellCount
        default:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueCell(cellType: CharacterDetailViewCell.self, for: indexPath)
            cell.update(with: characterViewModel, indexPath: indexPath)
            return cell
        default:
            return UITableViewCell()
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // Просто снимаем выделение, так как ячейки не интерактивны
        tableView.deselectRow(at: indexPath, animated: true)
    }
}
//MARK: - UITableViewDelegate
extension CharacterDetailViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let header = tableView.dequeueHeaderFooterViewCell(cellType: EpisodeHeaderSectionView.self)
        switch section {
        case 0:
            header.update(someText: CharacterDetailConstants.Strings.headerInfo)
        default:
            return nil
        }
        return header
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        switch section {
        case 0:
            return 54.5
        default:
            return 0.0
        }
    }
    

}
//MARK: - activityIndicator
extension CharacterDetailViewController {
    func stopActivityIndicator() {
        activityIndicator.stopAnimating()
    }

    func startActivityIndicator() {
        activityIndicator.startAnimating()
    }
}

extension CharacterDetailViewController {
    func themeDidChange(_ theme: Theme) {
        updateColorsForCurrentTheme()
    }
    
    func updateColorsForCurrentTheme() {
        view.backgroundColor = Colors.background
        contentView.backgroundColor = Colors.background
        tableView.backgroundColor = Colors.background
        activityIndicator.color = Colors.primaryText
        tableView.reloadData()
    }
}
