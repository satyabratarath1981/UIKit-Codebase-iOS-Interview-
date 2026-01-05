//
//  ViewController.swift
//  DIPVsDI
//
//  Created by Satyabrata Rath on 23/08/25.
//

import UIKit

// =====================================================
// MARK: - Dependency Inversion Principle (DIP)
// =====================================================
// DIP states: High-level modules should not depend on low-level modules.
// Both should depend on abstractions.
// Here: Checkout (high-level) depends only on PaymentService (abstraction),
// not on concrete PayPal or CreditCard implementations.

// MARK: - Abstraction (Protocol) -> DIP
protocol PaymentService {
    func pay(amount: Double) -> String
}

// MARK: - Concrete Implementations
// Each payment method implements the PaymentService abstraction.
// This allows us to add new payment methods without modifying Checkout.

class PayPalService: PaymentService {
    func pay(amount: Double) -> String {
        return "Paid $\(amount) using PayPal ✅"
    }
}

class CreditCardService: PaymentService {
    func pay(amount: Double) -> String {
        return "Paid $\(amount) using Credit Card 💳"
    }
}

// =====================================================
// ❌ BAD DESIGN: Without DIP/DI
// =====================================================
class CheckoutWithoutDIP {
    func processOrder(amount: Double, usePayPal: Bool) -> String {
        // ❌ Here we create concrete services directly.
        // This tightly couples CheckoutWithoutDIP to PayPalService and CreditCardService.
        if usePayPal {
            let service = PayPalService()
            return service.pay(amount: amount)
        } else {
            let service = CreditCardService()
            return service.pay(amount: amount)
        }
    }
}

// Problems:
// - Tight coupling: CheckoutWithoutDIP knows about *all* payment types.
// - Violates Open/Closed Principle: adding ApplePay would require editing this class.
// - Difficult to test: we can’t inject mock or fake services, only real ones.
// - Less flexible: not reusable in new contexts.

// =====================================================
// ✅ GOOD DESIGN: With DIP + DI
// =====================================================
class Checkout {
    // ✅ Checkout depends only on PaymentService protocol, not concrete classes.
    private let paymentService: PaymentService
    
    // ✅ Dependency Injection (DI) through the initializer.
    // The caller decides which service to inject.
    init(paymentService: PaymentService) {
        self.paymentService = paymentService
    }
    
    func processOrder(amount: Double) -> String {
        // ✅ This function works for *any* PaymentService implementation.
        return paymentService.pay(amount: amount)
    }
}

// Benefits:
// - Checkout is decoupled from PayPalService, CreditCardService, etc.
// - New payment types (ApplePay, UPI, etc.) can be added without touching Checkout.
// - Makes unit testing simple (we can inject a mock PaymentService).
// - Checkout is flexible and follows SOLID principles.

// =====================================================
// MARK: - ViewController Demo
// =====================================================
class ViewController: UIViewController {
    
    private let amount: Double = 100.0   // test amount
    private var messageLabel: UILabel!   // label to display result
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        setupUI()
    }
    
    private func setupUI() {
        // Label to display messages
        messageLabel = UILabel()
        messageLabel.text = "Select a payment method"
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0
        messageLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        messageLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(messageLabel)
        
        // -------------------------------------------------
        // ❌ Bad Example Buttons (direct instantiation)
        // -------------------------------------------------
        
        // PayPal Button (Bad Design)
        let badPayPalButton = UIButton(type: .system)
        badPayPalButton.setTitle("❌ Bad: Pay with PayPal", for: .normal)
        badPayPalButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        badPayPalButton.addTarget(self, action: #selector(badPayWithPayPal), for: .touchUpInside)
        badPayPalButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(badPayPalButton)
        
        // Credit Card Button (Bad Design)
        let badCreditCardButton = UIButton(type: .system)
        badCreditCardButton.setTitle("❌ Bad: Pay with Credit Card", for: .normal)
        badCreditCardButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        badCreditCardButton.addTarget(self, action: #selector(badPayWithCreditCard), for: .touchUpInside)
        badCreditCardButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(badCreditCardButton)
        
        // -------------------------------------------------
        // ✅ Good Example Buttons (using DIP + DI)
        // -------------------------------------------------
        
        // PayPal Button (Good Design)
        let goodPayPalButton = UIButton(type: .system)
        goodPayPalButton.setTitle("✅ Good: Pay with PayPal", for: .normal)
        goodPayPalButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        goodPayPalButton.addTarget(self, action: #selector(goodPayWithPayPal), for: .touchUpInside)
        goodPayPalButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(goodPayPalButton)
        
        // Credit Card Button (Good Design)
        let goodCreditCardButton = UIButton(type: .system)
        goodCreditCardButton.setTitle("✅ Good: Pay with Credit Card", for: .normal)
        goodCreditCardButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        goodCreditCardButton.addTarget(self, action: #selector(goodPayWithCreditCard), for: .touchUpInside)
        goodCreditCardButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(goodCreditCardButton)
        
        // -------------------------------------------------
        // Layout using Auto Layout
        // -------------------------------------------------
        NSLayoutConstraint.activate([
            messageLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            messageLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            messageLabel.widthAnchor.constraint(equalToConstant: 300),
            
            badPayPalButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            badPayPalButton.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: 40),
            
            badCreditCardButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            badCreditCardButton.topAnchor.constraint(equalTo: badPayPalButton.bottomAnchor, constant: 20),
            
            goodPayPalButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            goodPayPalButton.topAnchor.constraint(equalTo: badCreditCardButton.bottomAnchor, constant: 40),
            
            goodCreditCardButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            goodCreditCardButton.topAnchor.constraint(equalTo: goodPayPalButton.bottomAnchor, constant: 20)
        ])
    }
    
    // MARK: - Actions
    
    // ❌ Without DIP/DI (bad practice)
    @objc private func badPayWithPayPal() {
        let checkout = CheckoutWithoutDIP() // tightly coupled
        messageLabel.text = checkout.processOrder(amount: amount, usePayPal: true)
    }
    
    @objc private func badPayWithCreditCard() {
        let checkout = CheckoutWithoutDIP() // tightly coupled
        messageLabel.text = checkout.processOrder(amount: amount, usePayPal: false)
    }
    
    // ✅ With DIP + DI (good practice)
    @objc private func goodPayWithPayPal() {
        // Inject PayPalService into Checkout
        let checkout = Checkout(paymentService: PayPalService())
        messageLabel.text = checkout.processOrder(amount: amount)
    }
    
    @objc private func goodPayWithCreditCard() {
        // Inject CreditCardService into Checkout
        let checkout = Checkout(paymentService: CreditCardService())
        messageLabel.text = checkout.processOrder(amount: amount)
    }
}
