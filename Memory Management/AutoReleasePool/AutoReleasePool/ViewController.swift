//
//  ViewController.swift
//  AutoReleasePool
//
//  Created by Satyabrata Rath on 14/12/24.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    func processLargeImages() {
        let imagePaths = ["image1.jpg", "image2.jpg", "image3.jpg"] // Example paths

        for imagePath in imagePaths {
            autoreleasepool { // Start an autorelease pool
                if let image = UIImage(contentsOfFile: imagePath) {
                    // Process the image (e.g., create a thumbnail)
                    let thumbnail = image.resized(to: CGSize(width: 100, height: 100))
                    print("Thumbnail created for \(imagePath)")

                    // The `image` and `thumbnail` objects are released at the end of the autoreleasepool block.
                }
            }
        }
    }
}

extension UIImage {
    func resized(to size: CGSize) -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(size, false, 0.0)
        defer { UIGraphicsEndImageContext() }
        
        self.draw(in: CGRect(origin: .zero, size: size))
        return UIGraphicsGetImageFromCurrentImageContext()
    }
}
