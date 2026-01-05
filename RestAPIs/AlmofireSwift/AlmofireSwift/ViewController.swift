//
//  ViewController.swift
//  AlmofireSwift
//
//  Created by Satyabrata Rath on 08/12/24.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "UserCell", for: indexPath)
        let user = users[indexPath.row]
        cell.textLabel?.text = user.name
        cell.detailTextLabel?.text = user.email
        return cell
    }
    
    private let tableView = UITableView()
    private var users: [User] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        fetchUsers()
        createUser()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        title = "Users"
        
        // Configure tableView
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "UserCell")
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        // Layout
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }
    
    private func fetchUsers() {
        APIManager.shared.fetchUsers { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let users):
                    self?.users = users
                    self?.tableView.reloadData()
                case .failure(let error):
                    self?.showError(error.localizedDescription)
                }
            }
        }
    }
    
    private func createUser() {
        let newUser = User(name: "John Doe", email: "johndoe@example.com")

        APIManager.shared.createUser(user: newUser) { result in
            switch result {
            case .success(let response):
                print("Success: \(String(describing: response.message))")
            case .failure(let error):
                print("Error: \(error.localizedDescription)")
            }
        }
    }
    
    private func downloadFile()
    {
        let downloader = FileDownloader()
        downloader.downloadFile(from: "https://example.com/file.zip", to: "/path/to/save/file.zip") { result in
            switch result {
            case .success(let fileURL):
                print("Downloaded file saved at: \(fileURL)")
            case .failure(let error):
                print("Error downloading file: \(error.localizedDescription)")
            }
        }
    }
    
    private func uploadFile()
    {
        let uploader = FileUploader()
        let filePath = "/path/to/file.zip"
        let uploadURL = "https://example.com/upload"
        
        uploader.uploadFile(filePath: filePath, to: uploadURL) { result in
            switch result {
            case .success(let message):
                print(message)
            case .failure(let error):
                print("Error uploading file: \(error.localizedDescription)")
            }
        }
    }
    
    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

