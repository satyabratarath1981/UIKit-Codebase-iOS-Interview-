//
//  ViewController.swift
//  AccessControlExample
//
//  Created by Satyabrata Rath on 07/02/25.
//

import UIKit

// MARK: - Public Example (accessible from other modules)
// Public members can be accessed from other modules but are not overridable.
public class PublicClass {
    public init() {}
    public func greet() -> String {
        return "Hello from PublicClass!"
    }
}

// MARK: - Open Example (can be subclassed or overridden)
// Open allows subclassing and overriding, even from other modules.
open class OpenClass {
    public init() {}
    open func message() -> String {
        return "Hello from OpenClass!"
    }
}

// MARK: - Internal Example (default access)
// Internal members are accessible within the same module but not from other modules.
class InternalClass {
    func internalMessage() -> String {
        return "Hello from InternalClass!"
    }
}

// MARK: - Fileprivate Example (accessible within this file only)
// Fileprivate restricts access to the same file.
fileprivate class FilePrivateClass {
    func secretMessage() -> String {
        return "Hello from FilePrivateClass!"
    }
}

// MARK: - Private Example (accessible within the enclosing scope)
// Private restricts access to the enclosing declaration only.
class PrivateExample {
    private var hiddenMessage = "Hello from PrivateExample!"

    func revealMessage() -> String {
        return hiddenMessage
    }
}

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        setupUI()
    }

    private func setupUI() {
        let showMessagesButton = UIButton(type: .system)
        showMessagesButton.setTitle("Show Access Control Examples", for: .normal)
        showMessagesButton.addTarget(self, action: #selector(showMessages), for: .touchUpInside)

        showMessagesButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(showMessagesButton)
        NSLayoutConstraint.activate([
            showMessagesButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            showMessagesButton.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    @objc private func showMessages() {
        var messages = "Access Control Demonstration:\n\n"

        // Public Example
        let publicClass = PublicClass()
        messages += "Public: " + publicClass.greet() + "\n"

        // Open Example
        let openClass = OpenClass()
        messages += "Open: " + openClass.message() + "\n"

        // Internal Example
        let internalClass = InternalClass()
        messages += "Internal: " + internalClass.internalMessage() + "\n"

        // Fileprivate Example
        let filePrivateClass = FilePrivateClass()
        messages += "Fileprivate: " + filePrivateClass.secretMessage() + "\n"

        // Private Example
        let privateExample = PrivateExample()
        messages += "Private (via method): " + privateExample.revealMessage()

        showAlert(with: messages)
    }

    private func showAlert(with message: String) {
        let alert = UIAlertController(title: "Access Control Examples", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
    }
}

