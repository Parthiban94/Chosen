//
//  favouriteViewController.swift
//  ChosenDummy
//
//  Created by HTS-MACAir2345 on 16/02/26.
//

import UIKit

class favouriteViewController: UIViewController {
    
    @IBOutlet weak var titletextLabel: UILabel!
    
    @IBOutlet weak var textLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        textLabel.text = "Favourite list is empty"
        textLabel.textAlignment = .center
        titletextLabel.text = "Favourites"
        titletextLabel.textAlignment = .center
        
        setupbackupBtn()

    }
    
    
    func setupbackupBtn(){
        
        
        let backButton = UIButton(type: .system)
        backButton.tintColor = .black
        backButton.setImage(UIImage(systemName: "arrow.backward.square"), for: .normal)
        backButton.frame = CGRect(x: 16, y: 50, width: 30, height: 30)
        backButton.addTarget(self, action: #selector(backtapped), for: .touchUpInside)
        view.addSubview(backButton)
        print("button clicked")
    }

    @objc func backtapped(){
        
        self.navigationController?.popViewController(animated: true)
        
    }


}
