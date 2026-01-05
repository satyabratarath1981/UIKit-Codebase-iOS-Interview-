//
//  Extension.swift
//  ExtensionInSwift
//
//  Created by Satyabrata Rath on 19/01/25.
//

import UIKit

// MARK: - UIColor Extension
extension UIColor {
    static let appPrimaryColor = UIColor.systemBlue
    static let appSecondaryColor = UIColor.systemGreen
}

// MARK: - UIButton Extension
extension UIButton {
    func styleAsPrimaryButton() {
        self.backgroundColor = .appPrimaryColor
        self.setTitleColor(.white, for: .normal)
        self.layer.cornerRadius = 8
        self.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
    }
}

// MARK: - String Extension
extension String {
    func capitalizedString() -> String {
        return self.capitalized
    }

    func toDate(format: String = "yyyy-MM-dd") -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.date(from: self)
    }
}

// MARK: - Date Extension
extension Date {
    func formatToShortDate() -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter.string(from: self)
    }
}

// MARK: - Double Extension
extension Double {
    func formatAsCurrency() -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        return formatter.string(from: NSNumber(value: self)) ?? "\(self)"
    }
}
