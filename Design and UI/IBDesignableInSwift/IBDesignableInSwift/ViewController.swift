//
//  ViewController.swift
//  IBDesignableInSwift
//
//  Created by Satyabrata Rath on 13/01/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var customView: CustomRoundedView!
    @IBOutlet weak var radiusSlider: UISlider!
    @IBOutlet weak var widthSlider: UISlider!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        radiusSlider.value = Float(customView.cornerRadius)
        widthSlider.value = Float(customView.borderWidth)
    }
    
    @IBAction func radiusChanged(_ sender: UISlider) {
        customView.cornerRadius = CGFloat(sender.value)
    }
    
    @IBAction func widthChanged(_ sender: UISlider) {
        customView.borderWidth = CGFloat(sender.value)
    }
    
    @IBAction func changeColor(_ sender: UIButton) {
        let colors: [UIColor] = [.red, .blue, .green, .purple, .orange]
        customView.borderColor = colors.randomElement() ?? .black
    }
}
