//
//  ViewController.swift
//  CombineFrameworkWithTimer
//
//  Created by Satyabrata Rath on 17/01/25.
//

import UIKit
import Combine

class TimerViewController: UIViewController {
    private var cancellables = Set<AnyCancellable>()
    private let timerLabel = UILabel()
    private var countdown = 10

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        startCountdown()
    }

    private func setupUI() {
        view.backgroundColor = .white
        timerLabel.text = "10"
        timerLabel.font = UIFont.systemFont(ofSize: 40, weight: .bold)
        timerLabel.textAlignment = .center
        timerLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(timerLabel)

        NSLayoutConstraint.activate([
            timerLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            timerLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func startCountdown() {
        Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self else { return }
                if self.countdown > 0 {
                    self.countdown -= 1
                    self.timerLabel.text = "\(self.countdown)"
                }
            }
            .store(in: &cancellables)
    }
}

