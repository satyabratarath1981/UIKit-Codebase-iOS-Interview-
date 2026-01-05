//
//  Untitled.swift
//  ProtocolCompositionExample
//
//  Created by Satyabrata Rath on 11/01/25.
//

import UIKit

class PersonDetailViewController: UIViewController {
    private let person: IdentifiableEntity
    
    init(person: IdentifiableEntity) {
        self.person = person
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = person.name
        
        let label = UILabel()
        label.text = "Name: \(person.name)\nAge: \(person.age)"
        label.textAlignment = .center
        label.numberOfLines = 0
        
        view.addSubview(label)
        label.frame = CGRect(x: 50, y: 200, width: view.bounds.width - 100, height: 100)
    }
}
