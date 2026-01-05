//
//  ViewController.swift
//  StockPriceViewController
//
//  Created by Satyabrata Rath on 25/07/25.
//

import UIKit
import Combine

// MARK: - Model
struct Stock: Identifiable {
    let id: UUID
    var name: String
    var price: Double
    var isUpdated: Bool = false
}

// MARK: - ViewModel
class StockViewModel {
    @Published var stocks: [Stock] = []
    private var cancellables = Set<AnyCancellable>()
    private var timer: Timer?

    init() {
        startSimulatingStockUpdates()
    }

    func startSimulatingStockUpdates() {
        // Simulate stock updates every 0.5 seconds
        timer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in
            DispatchQueue.global().async {
                let updatedStocks = self.stocks.map { stock -> Stock in
                    var newStock = stock
                    newStock.price += Double.random(in: -1...1)
                    newStock.isUpdated = true
                    return newStock
                }
                DispatchQueue.main.async {
                    self.stocks = updatedStocks
                }
            }
        }

        // Initialize with dummy stocks
        stocks = (1...10).map { i in
            Stock(id: UUID(), name: "Stock \(i)", price: Double.random(in: 100...500))
        }
    }

    deinit {
        timer?.invalidate()
    }
}

// MARK: - ViewController
class ViewController: UIViewController, UITableViewDataSource {

    private var viewModel = StockViewModel()
    private var cancellables = Set<AnyCancellable>()
    private let tableView = UITableView()
    private var currentStocks: [Stock] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Live Stock Prices"
        view.backgroundColor = .white
        setupTableView()
        bindViewModel()
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.frame = view.bounds
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.addSubview(tableView)
    }

    private func bindViewModel() {
        viewModel.$stocks
            .receive(on: DispatchQueue.main)
            .throttle(for: .seconds(1), scheduler: DispatchQueue.main, latest: true)
            .sink { [weak self] updatedStocks in
                guard let self = self else { return }

                // Initial load (first time)
                if self.currentStocks.isEmpty {
                    self.currentStocks = updatedStocks
                    self.tableView.reloadData()
                    return
                }

                // Identify changed rows
                let updatedIndexPaths: [IndexPath] = updatedStocks.enumerated().compactMap { index, newStock in
                    if newStock.price != self.currentStocks[index].price {
                        return IndexPath(row: index, section: 0)
                    }
                    return nil
                }

                self.currentStocks = updatedStocks
                self.tableView.reloadRows(at: updatedIndexPaths, with: .automatic)
            }
            .store(in: &cancellables)
    }

    // MARK: - UITableViewDataSource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return currentStocks.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let stock = currentStocks[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = "\(stock.name): ₹\(String(format: "%.2f", stock.price))"
        return cell
    }
}

