//
//  EpisodeViewController.swift
//  RickAndMorty
//
//  Created by Rauan on 20.08.2025.
//  
//

import UIKit

final class EpisodeViewController: UIViewController, ThemeManagerDelegate {
	private let output: EpisodeViewOutput
    private var tableView = UITableView(frame: .zero, style: .plain)
    private var viewModels: [EpisodeViewModel] = []
    
    private lazy var activityIndicator: UIActivityIndicatorView = {
        let activity = UIActivityIndicatorView(style: .medium)
        activity.hidesWhenStopped = true
        activity.color = Colors.primaryText
        activity.translatesAutoresizingMaskIntoConstraints = false
        return activity
    }()

    init(output: EpisodeViewOutput) {
        self.output = output
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
	    override func viewDidLoad() {
		super.viewDidLoad()
        setupUI()
        setupTableView()
        output.viewDidLoad()
        ThemeManager.shared.addDelegate(self)
	}
    
    deinit {
        ThemeManager.shared.removeDelegate(self)
    }
    
    private func setupUI() {
        view.backgroundColor = Colors.background
    }
}
// MARK: - EpisodeViewInput from Presenter
extension EpisodeViewController: EpisodeViewInput {
    func set(viewModels: [EpisodeViewModel]) {
        self.viewModels = viewModels
        DispatchQueue.main.async {
            if self.viewModels.isEmpty {
                self.tableView.setEmptyMessage(message: EpisodeConstants.Strings.emptyMessage)
            } else {
                self.tableView.restore()
                self.tableView.reloadData()
            }
        }
    }
    
    func didError() {
        DispatchQueue.main.async {
            if self.viewModels.isEmpty {
                self.tableView.performBatchUpdates {
                    var indexPaths: [IndexPath] = []
                    for s in 0..<self.tableView.numberOfSections {
                        for i in 0..<self.tableView.numberOfRows(inSection: s) {
                            indexPaths.append(IndexPath(row: i, section: s))
                        }
                    }
                    self.tableView.deleteRows(at: indexPaths, with: .automatic)
                } completion: {_ in
                    self.tableView.setEmptyMessage(message: EpisodeConstants.Strings.emptyMessage)
                }
            }
        }
    }
}

private extension EpisodeViewController {
    func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.isUserInteractionEnabled = true
        tableView.showsVerticalScrollIndicator = false
        tableView.backgroundColor = Colors.background
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(EpisodeCell.self)
        
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = .zero
        }
        tableView.sectionFooterHeight = .zero
        
        tableView.addSubview(activityIndicator)
        
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}
// MARK: - UITableViewDelegate
extension EpisodeViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let generator = UISelectionFeedbackGenerator()
        let viewModel = viewModels[indexPath.row]
        generator.prepare()
        generator.selectionChanged()
        output.onRowTap(with: viewModel)
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        output.willDisplay(at: indexPath.item, on: 0)
    }
}
// MARK: - UITableViewDataSource
extension EpisodeViewController: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModels.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueCell(cellType: EpisodeCell.self, for: indexPath)
        let viewModel = viewModels[indexPath.row]
        cell.selectionStyle = .none
        cell.update(with: viewModel)
        return cell
    }
}
//MARK: - activityIndicator
extension EpisodeViewController {
    func stopActivityIndicator() {
        activityIndicator.stopAnimating()
    }

    func startActivityIndicator() {
        activityIndicator.startAnimating()
    }
}

extension EpisodeViewController {
    func themeDidChange(_ theme: Theme) {
        updateColorsForCurrentTheme()
    }
    
    func updateColorsForCurrentTheme() {
        view.backgroundColor = Colors.background
        tableView.backgroundColor = Colors.background
        activityIndicator.color = Colors.primaryText
        tableView.reloadData()
    }
}
