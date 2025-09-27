//
//  ViewController.swift
//  MyApp
//
//  Created by Robert Ryan on 9/27/25.
//

import UIKit

class ViewController: UITableViewController {
    private let viewModel = BreachViewModel()
    private var dataSource: UITableViewDiffableDataSource<Section, Breach>!

    override func viewDidLoad() {
        super.viewDidLoad()
        configureTableView()
    }

    override func updateProperties() {
        updateTableView()
    }
}

// MARK: - Actions

extension ViewController {
    @IBAction func didTapButton(_ sender: Any) {
        Task {
            do {
                try await fetchBreaches()
            } catch {
                print(error)
            }
        }
    }
}

// MARK: - Private table view related code

private extension ViewController {
    func configureTableView() {
        dataSource = .init(tableView: tableView) { (tableView, indexPath, breach: Breach) in
            let cell = tableView.dequeueReusableCell(withIdentifier: "BreachCell", for: indexPath)
            cell.textLabel?.text = breach.title
            cell.detailTextLabel?.text = breach.type
            return cell
        }
        updateTableView()
    }

    func updateTableView() {
        var snapshot = NSDiffableDataSourceSnapshot<Section, Breach>()

        snapshot.appendSections([.main])
        snapshot.appendItems(viewModel.breaches)

        dataSource.apply(snapshot)
    }
}

// MARK: - Private implementation

private extension ViewController {
    func fetchBreaches() async throws {
        try await viewModel.fetchBreaches()
    }
}

// MARK: - Types

private extension ViewController {
    nonisolated enum Section: Hashable {
        case main
    }
}
