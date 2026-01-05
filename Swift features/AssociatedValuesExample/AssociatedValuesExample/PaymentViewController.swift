//
//  ViewController.swift
//  AssociatedValuesExample
//
//  Created by Satyabrata Rath on 07/02/25.
//

import UIKit

// Enum with associated values
enum PaymentMethod {
    case creditCard(number: String, holder: String)
    case bankTransfer(accountName: String, bankName: String)
    case cryptoWallet(walletID: String)
}

class PaymentViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    private let paymentMethods: [PaymentMethod] = [
        .creditCard(number: "**** **** **** 1234", holder: "John Doe"),
        .bankTransfer(accountName: "John Doe Savings", bankName: "Swift National Bank"),
        .cryptoWallet(walletID: "0xABC123XYZ987")
    ]
    
    private let tableView = UITableView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Payment Methods"
        view.backgroundColor = .systemBackground

        setupTableView()
    }

    private func setupTableView() {
        tableView.frame = view.bounds
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.addSubview(tableView)
    }

    // MARK: - UITableViewDataSource

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return paymentMethods.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let method = paymentMethods[indexPath.row]

        switch method {
        case .creditCard(_, let holder):
            cell.textLabel?.text = "Credit Card (\(holder))"
        case .bankTransfer(let accountName, _):
            cell.textLabel?.text = "Bank Transfer (\(accountName))"
        case .cryptoWallet(let walletID):
            cell.textLabel?.text = "Crypto Wallet (\(walletID.prefix(6))...)"
        }

        return cell
    }

    // MARK: - UITableViewDelegate

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        let method = paymentMethods[indexPath.row]
        var message = ""

        switch method {
        case .creditCard(let number, let holder):
            message = "Credit Card\nNumber: \(number)\nHolder: \(holder)"
        case .bankTransfer(let accountName, let bankName):
            message = "Bank Transfer\nAccount: \(accountName)\nBank: \(bankName)"
        case .cryptoWallet(let walletID):
            message = "Crypto Wallet\nID: \(walletID)"
        }

        let alert = UIAlertController(title: "Payment Details", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}


