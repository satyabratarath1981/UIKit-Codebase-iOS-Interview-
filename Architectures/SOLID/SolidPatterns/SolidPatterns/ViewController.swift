//
//  ViewController.swift
//  SolidPatterns
//
//  Created by Satyabrata Rath on 23/08/25.
//

import UIKit

// =======================================================
// MARK: - 1. SRP (Single Responsibility Principle)
// =======================================================

// ✅ Good Design (SRP Applied):
// This class has **only one reason to change**: the way the label looks.
// It doesn’t fetch data or handle gestures. Its responsibility is ONLY
// to configure and provide a label.
class SingleResponsibilityDemo {
    let label = UILabel()
    
    init() {
        label.text = "Hello SOLID UIKit!"
        label.textColor = .black
        label.textAlignment = .center
    }
}

// ❌ Bad Design (SRP Violation):
// Here a single class is doing too many unrelated things:
// 1. Handling UI (label creation)
// 2. Networking (fetching data from server)
// 3. Event Handling (tap gesture)
// If any one of these concerns changes, the whole class must be modified.
class BadSingleResponsibility {
    let label = UILabel()
    
    init() {
        // UI + Networking mixed
        label.text = fetchDataFromServer()
        
        // UI + Event handling mixed
        label.addGestureRecognizer(
            UITapGestureRecognizer(target: self, action: #selector(handleTap))
        )
    }
    
    private func fetchDataFromServer() -> String {
        // Fake networking
        return "Fetched Text"
    }
    
    @objc private func handleTap() {
        print("Label tapped!")
    }
}

// =======================================================
// MARK: - 2. OCP (Open/Closed Principle)
// =======================================================

// ✅ Good Design (OCP Applied):
// UIButton is extended via subclassing. The base class is closed
// for modification (we don’t touch UIKit’s UIButton directly),
// but open for extension (we add custom style in a subclass).
class RoundedButton: UIButton {
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupStyle()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupStyle()
    }
    
    private func setupStyle() {
        self.layer.cornerRadius = 12
        self.backgroundColor = .systemBlue
        self.setTitleColor(.white, for: .normal)
    }
}

// ❌ Bad Design (OCP Violation):
// Styling logic is scattered in a function. If style changes are needed,
// developers must edit this function or duplicate logic elsewhere.
// This breaks OCP since the function must be *modified* for every new style.
func styleButtonBadly(_ button: UIButton) {
    button.layer.cornerRadius = 12
    button.backgroundColor = .systemBlue
    button.setTitleColor(.white, for: .normal)
}

// =======================================================
// MARK: - 3. LSP (Liskov Substitution Principle)
// =======================================================

// ✅ Good Design (LSP Applied):
// UITableView is a subclass of UIScrollView.
// It behaves consistently with expectations: we can use UITableView
// anywhere a UIScrollView is required.
func configureScrollView(_ scrollView: UIScrollView) {
    scrollView.backgroundColor = .lightGray
    scrollView.isScrollEnabled = true
}

// ❌ Bad Design (LSP Violation):
// This subclass of UITableView breaks the rules of substitutability.
// Developers expect `isScrollEnabled` to work normally,
// but this class overrides it in a way that ignores developer intent.
class BrokenTableView: UITableView {
    override var isScrollEnabled: Bool {
        get { return false } // Always disables scrolling ❌
        set { /* ignoring developer input */ }
    }
}

// =======================================================
// MARK: - 4. ISP (Interface Segregation Principle)
// =======================================================

// ✅ Good Design (ISP Applied):
// UITableView separates concerns using different protocols:
// - UITableViewDataSource handles data
// - UITableViewDelegate handles interactions
// This allows classes to implement ONLY what they need.
class MyTableHandler: NSObject, UITableViewDataSource, UITableViewDelegate {
    
    let data = ["Apple", "Banana", "Cherry"]
    
    // DataSource → responsible only for data population
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .default, reuseIdentifier: "cell")
        cell.textLabel?.text = data[indexPath.row]
        return cell
    }
    
    // Delegate → responsible only for user interaction
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("Tapped \(data[indexPath.row])")
    }
}

// ❌ Bad Design (ISP Violation):
// This class conforms to many protocols (DataSource, Delegate, ScrollViewDelegate,
// TextFieldDelegate), even though it doesn’t need all of them.
// This forces unnecessary responsibilities and violates ISP.
class BadTableHandler: NSObject, UITableViewDataSource, UITableViewDelegate, UIScrollViewDelegate, UITextFieldDelegate {
    
    let data = ["A", "B", "C"]
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { data.count }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        UITableViewCell()
    }
    
    // Unnecessary protocol methods → extra baggage
    func scrollViewDidScroll(_ scrollView: UIScrollView) { }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool { return true }
}

// =======================================================
// MARK: - 5. DIP (Dependency Inversion Principle)
// =======================================================

// ✅ Good Design (DIP Applied):
// UITextField depends on an abstraction (UITextFieldDelegate).
// Our handler conforms to that abstraction, meaning we can swap it easily
// without changing UITextField itself.
class MyTextFieldHandler: NSObject, UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        print("Return pressed: \(textField.text ?? "")")
        textField.resignFirstResponder()
        return true
    }
}

// ❌ Bad Design (DIP Violation):
// The logic is tied directly to a concrete UITextField,
// meaning the field itself depends on this concrete implementation.
// There’s no abstraction layer for flexibility.
class BadTextFieldHandler {
    func handleReturn(textField: UITextField) {
        print("Return pressed: \(textField.text ?? "")")
    }
}

// =======================================================
// MARK: - Main ViewController
// =======================================================

class ViewController: UIViewController {
    
    // SRP
    let labelDemo = SingleResponsibilityDemo()
    let badLabelDemo = BadSingleResponsibility()
    
    // OCP
    let button = RoundedButton(type: .system)
    
    // ISP
    let tableView = UITableView()
    let tableHandler = MyTableHandler()
    let badTableHandler = BadTableHandler()
    
    // DIP
    let textField = UITextField()
    let textFieldHandler = MyTextFieldHandler()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        // ---------------------------------
        // ✅ SRP Good Example
        let label = labelDemo.label
        label.frame = CGRect(x: 40, y: 100, width: view.frame.width - 80, height: 40)
        view.addSubview(label)
        
        // ❌ SRP Bad Example
        let badLabel = badLabelDemo.label
        badLabel.frame = CGRect(x: 40, y: 150, width: view.frame.width - 80, height: 40)
        view.addSubview(badLabel)
        
        // ---------------------------------
        // ✅ OCP Good Example
        button.setTitle("Click Me", for: .normal)
        button.frame = CGRect(x: 100, y: 210, width: 200, height: 50)
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        view.addSubview(button)
        
        // ❌ OCP Bad Example
        let badButton = UIButton(type: .system)
        badButton.setTitle("Bad Style", for: .normal)
        badButton.frame = CGRect(x: 100, y: 270, width: 200, height: 50)
        styleButtonBadly(badButton)
        view.addSubview(badButton)
        
        // ---------------------------------
        // ✅ DIP Good Example
        textField.frame = CGRect(x: 40, y: 340, width: view.frame.width - 80, height: 40)
        textField.borderStyle = .roundedRect
        textField.placeholder = "Type something..."
        textField.delegate = textFieldHandler
        view.addSubview(textField)
        
        // ---------------------------------
        // ✅ ISP Good Example
        tableView.frame = CGRect(x: 0, y: 400, width: view.frame.width, height: 200)
        tableView.dataSource = tableHandler
        tableView.delegate = tableHandler
        view.addSubview(tableView)
        
        // ❌ ISP Bad Example
        let badTable = UITableView(frame: CGRect(x: 0, y: 620, width: view.frame.width, height: 200))
        badTable.dataSource = badTableHandler
        badTable.delegate = badTableHandler
        view.addSubview(badTable)
        
        // ---------------------------------
        // ✅ LSP Good Example
        let lspGoodTable = UITableView(frame: CGRect(x: 0, y: 830, width: view.frame.width, height: 150))
        configureScrollView(lspGoodTable) // Works fine since UITableView is a UIScrollView
        view.addSubview(lspGoodTable)
        
        // ❌ LSP Bad Example
        let brokenTable = BrokenTableView(frame: CGRect(x: 0, y: 1000, width: view.frame.width, height: 150))
        configureScrollView(brokenTable) // Developer expects scrolling, but it is disabled
        view.addSubview(brokenTable)
    }
    
    @objc func buttonTapped() {
        print("Rounded Button Tapped ✅")
    }
}
