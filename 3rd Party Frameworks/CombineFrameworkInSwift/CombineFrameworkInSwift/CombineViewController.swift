//
//  ViewController.swift
//  CombineFrameworkInSwift
//
//  Created by Satyabrata Rath on 17/01/25.
//

import UIKit
import Combine

class CombineViewController: UIViewController {
    private var cancellables = Set<AnyCancellable>()
    
    private let textField = UITextField()
    private let displayLabel = UILabel()
    private let actionButton = UIButton(type: .system)
    
    private let textSubject = CurrentValueSubject<String, Never>("")
    private let buttonTapSubject = PassthroughSubject<Void, Never>()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        textField.borderStyle = .roundedRect
        textField.placeholder = "Enter text"
        
        displayLabel.text = "Output will appear here"
        displayLabel.textAlignment = .center
        
        actionButton.setTitle("Tap Me", for: .normal)
        
        let stack = UIStackView(arrangedSubviews: [textField, displayLabel, actionButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stack)
        
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.8)
        ])
    }
    
    private func setupBindings() {
        // Handle text field input with debounce
        textField.publisher(for: \.text)
            .compactMap { $0 }
            .debounce(for: .milliseconds(500), scheduler: RunLoop.main)
            .sink { [weak self] text in
                self?.textSubject.send(text)
            }
            .store(in: &cancellables)
        
        // Update label with transformed text
        textSubject
            .map { "Processed: \($0.uppercased())" }
            .assign(to: \.text, on: displayLabel)
            .store(in: &cancellables)
        
        // Handle button tap
        actionButton.publisher(for: .touchUpInside)
            .sink { [weak self] _ in
                self?.buttonTapSubject.send()
            }
            .store(in: &cancellables)
        
        buttonTapSubject
            .sink { [weak self] in
                self?.displayLabel.text = "Button Clicked!"
            }
            .store(in: &cancellables)
    }
}

// MARK: - Extensions
extension UIControl {
    func publisher(for event: UIControl.Event) -> AnyPublisher<Void, Never> {
        return UIControlPublisher(control: self, event: event).eraseToAnyPublisher()
    }
}

struct UIControlPublisher: Publisher {
    typealias Output = Void
    typealias Failure = Never
    
    private let control: UIControl
    private let event: UIControl.Event
    
    init(control: UIControl, event: UIControl.Event) {
        self.control = control
        self.event = event
    }
    
    func receive<S>(subscriber: S) where S : Subscriber, Never == S.Failure, Void == S.Input {
        let subscription = UIControlSubscription(subscriber: subscriber, control: control, event: event)
        subscriber.receive(subscription: subscription)
    }
}

final class UIControlSubscription<S: Subscriber>: Subscription where S.Input == Void, S.Failure == Never {
    private var subscriber: S?
    private weak var control: UIControl?
    private let event: UIControl.Event
    
    init(subscriber: S, control: UIControl, event: UIControl.Event) {
        self.subscriber = subscriber
        self.control = control
        self.event = event
        control.addTarget(self, action: #selector(eventHandler), for: event)
    }
    
    func request(_ demand: Subscribers.Demand) {}
    
    func cancel() {
        subscriber = nil
    }
    
    @objc private func eventHandler() {
        _ = subscriber?.receive(())
    }
}

