//
//  ViewController.swift
//  QOSUserInteractive
//
//  Created by Satyabrata Rath on 20/08/25.
//

//📌 What is QoS .userInteractive?
//    •    Highest priority queue.
//    •    Used for UI-related tasks that must complete immediately for a smooth user experience.
//    •    Should be used for short, quick operations that directly affect UI responsiveness (e.g., animations, event handling, fast calculations).
//
//⸻
//
//✅ Real-Time Project Example: Image Filtering in a Photo Editing App
//
//Imagine you’re building a photo editing app. When the user taps “Apply Filter”, you want the image to be processed immediately and the UI updated instantly. If it lags, the user feels the app is “frozen.”
                    
import UIKit

class FilterViewController: UIViewController {
    
    let imageView = UIImageView()
    let applyButton = UIButton(type: .system)
    
    // Safe optional (not force unwrapped)
    var originalImage: UIImage?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        // Try to load image, otherwise stay nil
        originalImage = UIImage(named: "sample_photo")
        
        setupUI()
    }
    
    func setupUI() {
        // Show either the original image or a fallback
        imageView.image = originalImage ?? UIImage(systemName: "photo")
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        applyButton.setTitle("Apply Filter", for: .normal)
        applyButton.addTarget(self, action: #selector(applyFilter), for: .touchUpInside)
        applyButton.translatesAutoresizingMaskIntoConstraints = false
        
        let stack = UIStackView(arrangedSubviews: [imageView, applyButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stack)
        
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.8),
            imageView.heightAnchor.constraint(equalTo: stack.heightAnchor, multiplier: 0.7)
        ])
    }
    
    @objc func applyFilter() {
        guard let image = originalImage else {
            print("⚠️ No image available to filter")
            return
        }
        
        // QoS.userInteractive → high priority (instant feedback)
        DispatchQueue.global(qos: .userInteractive).async {
            let filteredImage = self.applySepiaFilter(to: image)
            
            DispatchQueue.main.async {
                self.imageView.image = filteredImage
            }
        }
    }
    
    func applySepiaFilter(to image: UIImage) -> UIImage? {
        guard let ciImage = CIImage(image: image) else { return nil }
        
        let filter = CIFilter(name: "CISepiaTone")
        filter?.setValue(ciImage, forKey: kCIInputImageKey)
        filter?.setValue(0.8, forKey: kCIInputIntensityKey)
        
        let context = CIContext()
        if let output = filter?.outputImage,
           let cgImage = context.createCGImage(output, from: output.extent) {
            return UIImage(cgImage: cgImage)
        }
        return nil
    }
}

//🔎 Explanation
//    •    DispatchQueue.global(qos: .userInteractive) → ensures the filter is applied as fast as possible because the user is waiting.
//    •    After processing, DispatchQueue.main.async updates the UI immediately.
//    •    If we had used .background or .utility, the task might be delayed → user sees lag or unresponsive UI.
//
//⸻
//
//💡 Other Real-Time Use Cases for .userInteractive
//    1.    Drawing/Sketching Apps – rendering strokes immediately as the user draws.
//    2.    Gaming Apps – updating player position and animations instantly.
//    3.    Chat Apps – instantly showing “message sent” animation when the user taps send.
//    4.    Navigation Apps – recalculating the route instantly when user takes a wrong turn.
