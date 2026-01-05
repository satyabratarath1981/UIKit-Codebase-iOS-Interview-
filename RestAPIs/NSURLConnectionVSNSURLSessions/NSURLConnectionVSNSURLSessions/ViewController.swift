//
//  ViewController.swift
//  NSURLConnectionVSNSURLSessions
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

class ViewController: UIViewController {
    private let textView = UITextView()
    private let sessionButton = UIButton(type: .system)
    private let connectionButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        textView.frame = CGRect(x: 20, y: 100, width: view.frame.width - 40, height: 300)
        textView.isEditable = false
        view.addSubview(textView)
        
        sessionButton.frame = CGRect(x: 20, y: 420, width: view.frame.width - 40, height: 50)
        sessionButton.setTitle("Fetch with NSURLSession", for: .normal)
        sessionButton.addTarget(self, action: #selector(fetchWithNSURLSession), for: .touchUpInside)
        view.addSubview(sessionButton)
        
        connectionButton.frame = CGRect(x: 20, y: 480, width: view.frame.width - 40, height: 50)
        connectionButton.setTitle("Fetch with NSURLConnection", for: .normal)
        connectionButton.addTarget(self, action: #selector(fetchWithNSURLConnection), for: .touchUpInside)
        view.addSubview(connectionButton)
    }
    
    @objc private func fetchWithNSURLSession() {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/todos/1") else { return }
        let session = URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data, let jsonString = String(data: data, encoding: .utf8) {
                DispatchQueue.main.async {
                    self.textView.text = "NSURLSession:\n" + jsonString
                }
            }
        }
        session.resume()
    }
    
    @objc private func fetchWithNSURLConnection() {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/todos/1") else { return }
        let request = URLRequest(url: url)
        NSURLConnection.sendAsynchronousRequest(request, queue: OperationQueue.main) { response, data, error in
            if let data = data, let jsonString = String(data: data, encoding: .utf8) {
                DispatchQueue.main.async {
                    self.textView.text = "NSURLConnection:\n" + jsonString
                }
            }
        }
    }
}


