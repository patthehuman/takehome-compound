//
//  AdvisorSnapshot.swift
//  compound-takehome
//
//  Created by Patrick Meyer on 10/3/25.
//


import UIKit

final class AdvisorListViewController: UIViewController {
    
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private let repository: FirmRepository
    private var data: [AdvisorSnapshot] = []
    private var sortMode: FirmRepository.SortMode = .byName { didSet { reload() } }
    private var searchController: UISearchController!

    init(repository: FirmRepository) { self.repository = repository; super.init(nibName: nil, bundle: nil) }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Advisors"
        view.backgroundColor = .systemBackground
        setupTable(); setupSortControl(); setupSearch(); reload()
    }

    private func setupTable() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(AdvisorCell.self, forCellReuseIdentifier: AdvisorCell.reuseID)
        tableView.dataSource = self; tableView.delegate = self
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func setupSortControl() {
        let seg = UISegmentedControl(items: ["Name", "AUM"]); seg.selectedSegmentIndex = sortMode.rawValue
        seg.addTarget(self, action: #selector(sortChanged(_:)), for: .valueChanged)
        navigationItem.titleView = seg
    }

    private func setupSearch() {
        searchController = UISearchController(searchResultsController: nil)
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Filter by advisor name"
        navigationItem.searchController = searchController
        definesPresentationContext = true
    }

    @objc private func sortChanged(_ sender: UISegmentedControl) {
        sortMode = FirmRepository.SortMode(rawValue: sender.selectedSegmentIndex) ?? .byName
    }

    private func reload() {
        do { data = try repository.advisorSnapshots(sort: sortMode, filter: searchController?.searchBar.text); tableView.reloadData() }
        catch {
            let a = UIAlertController(title: "Load Failed", message: error.localizedDescription, preferredStyle: .alert)
            a.addAction(UIAlertAction(title: "OK", style: .default))
            present(a, animated: true)
        }
    }
}

extension AdvisorListViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: AdvisorCell.reuseID, for: indexPath) as! AdvisorCell
        cell.configure(with: data[indexPath.row])
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        navigationController?.pushViewController(AccountsViewController(snapshot: data[indexPath.row]), animated: true)
    }
}

extension AdvisorListViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        reload()
    }
}

final class AdvisorCell: UITableViewCell {
    
    static let reuseID = "AdvisorCell"
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: .subtitle, reuseIdentifier: reuseIdentifier)
        accessoryType = .disclosureIndicator
        textLabel?.font = .preferredFont(forTextStyle: .headline)
        detailTextLabel?.font = .preferredFont(forTextStyle: .subheadline)
        detailTextLabel?.textColor = .secondaryLabel
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func configure(with snapshot: AdvisorSnapshot) {
        textLabel?.text = snapshot.advisor.name
        let aum = Formatters.currency.string(from: NSNumber(value: snapshot.totalMarketValue)) ?? "—"
        detailTextLabel?.text = "Accounts: \(snapshot.accounts.count)  |  AUM: \(aum)"
    }
}
