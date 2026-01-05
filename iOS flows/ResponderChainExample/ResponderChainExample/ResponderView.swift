//
//  ResponderView.swift
//  ResponderChainExample
//
//  Created by Satyabrata Rath on 10/01/25.
//

import UIKit

class ResponderView: UIView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .lightGray
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    // Mark:- Touch Handling
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        print("\(self) recieved touch")
        next?.touchesBegan(touches, with: event) // Pass to next responder
    }
    
    // Mark:- Shake Gesture Handling
    override var canBecomeFirstResponder: Bool {
        true
    }
    
    override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if motion == .motionShake {
            print("\(self) detected a shake")
        }
    }
}
