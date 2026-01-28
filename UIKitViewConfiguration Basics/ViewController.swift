//
//  ViewController.swift
//  UIKitViewConfiguration Basics
//
//  Created by Vedant Patil on 28/01/26.
//

import UIKit

class ViewController: UIViewController {
    
    var titleLabel: UILabel = {
        let titleLabel = UILabel()
        titleLabel.text = "Vedant Patil"
        titleLabel.textColor = .blue
        titleLabel.font = .systemFont(ofSize: 24)
        titleLabel.backgroundColor = .yellow
        titleLabel.numberOfLines = 0
        return titleLabel
    }()
    
    var button: UIButton = {
        let button = UIButton()
        button.setTitle("Our Button", for: .normal)
        button.backgroundColor = .green
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpViews()
    }
    
    func setUpViews() {
        view.addSubview(titleLabel)
        view.addSubview(button)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 200),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 10),
            titleLabel.widthAnchor.constraint(equalToConstant: 200)
        ])
        button.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            button.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 10),
            button.widthAnchor.constraint(equalToConstant: 200)
        ])
        
        view.backgroundColor = .red
    }
}

// KeyLearning:

// every sub-view which is added in the view needs it's size and position
// if I don't give it a size and position sometimes it will get an intrinsic size of zero and won't be visible
// basically every view needs enough constraints to be given
// and also some things can be intrinsic like intrinsic size, width and height
// so not necessary that we give all the constraints like top, bottom, leading and trailing
// but the most imp things is YOU NEED TO SPECIFY IT"S SIZE AND POSITION
