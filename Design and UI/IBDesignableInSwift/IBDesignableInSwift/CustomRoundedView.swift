//
//  CustomRoundedView.swift
//  IBDesignableInSwift
//
//  Created by Satyabrata Rath on 13/01/25.
//

import UIKit

@IBDesignable
class CustomRoundedView: UIView {
    
    @IBInspectable var cornerRadius: CGFloat = 10 {
        didSet { updateUI() }
    }
    
    @IBInspectable var borderWidth: CGFloat = 2 {
        didSet { updateUI() }
    }
    
    @IBInspectable var borderColor: UIColor = .blue {
        didSet { updateUI() }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        updateUI()
    }
    
    private func updateUI() {
        layer.cornerRadius = cornerRadius
        layer.borderWidth = borderWidth
        layer.borderColor = borderColor.cgColor
    }
}
