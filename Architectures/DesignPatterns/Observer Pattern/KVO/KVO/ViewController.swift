//
//  ViewController.swift
//  KVO
//
//  Created by Satyabrata Rath on 25/08/25.
//

import UIKit

class ViewController: UIViewController {
    let scrollView = UIScrollView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .lightGray
        
        setupScrollView()
        
        // ------------------------------------------------
        // OBSERVER PATTERN (KVO - Key-Value Observing)
        // ------------------------------------------------
        // Definition:
        // KVO lets an object observe changes to properties of
        // another object dynamically at runtime.
        //
        // Explanation:
        // Here, this view controller observes the scrollView’s
        // contentOffset property. Whenever it changes (user scrolls),
        // this observer is notified.
        scrollView.addObserver(self, forKeyPath: "contentOffset", options: .new, context: nil)
    }
    
    func setupScrollView() {
        scrollView.frame = view.bounds
        scrollView.backgroundColor = .white
        view.addSubview(scrollView)
        
        // Add dummy content so scrolling is possible
        let contentHeight: CGFloat = 2000
        let contentView = UIView(frame: CGRect(x: 0, y: 0, width: view.bounds.width, height: contentHeight))
        scrollView.addSubview(contentView)
        
        // Fill with labels so it's visually scrollable
        for i in 0..<30 {
            let label = UILabel(frame: CGRect(x: 20, y: CGFloat(i) * 60, width: 300, height: 40))
            label.text = "Row \(i + 1)"
            label.textColor = .black
            contentView.addSubview(label)
        }
        
        scrollView.contentSize = CGSize(width: view.bounds.width, height: contentHeight)
    }
    
    // MARK: - KVO Observation
    override func observeValue(forKeyPath keyPath: String?, of object: Any?,
                               change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        if keyPath == "contentOffset" {
            print("📜 ScrollView scrolled - Observer Pattern via KVO")
        }
    }
    
    // MARK: - Clean up
    deinit {
        scrollView.removeObserver(self, forKeyPath: "contentOffset")
    }
}

