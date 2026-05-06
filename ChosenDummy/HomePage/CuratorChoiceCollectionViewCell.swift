//
//  CuratorChoiceCollectionViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 17/04/26.
//

import UIKit

class CuratorChoiceCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var curatorView: UIView!
    

    @IBOutlet weak var CuratorTitlelbl: UILabel!
    @IBOutlet weak var CuratorImageView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        
        curatorView.backgroundColor = .black
            
            // Rounded ONLY top corners
        curatorView.layer.cornerRadius = 20
        curatorView.layer.maskedCorners = [
                .layerMinXMinYCorner,
                .layerMaxXMinYCorner
            ]
        curatorView.clipsToBounds = true
            
        CuratorTitlelbl.textColor = .white
        CuratorTitlelbl.textAlignment = .center
        //CuratorTitlelbl.font = UIFont.boldSystemFont(ofSize: 18)
        
        // Initialization code
    }
    
    
    func configure(imageName: String, title: String) {
            CuratorImageView.image = UIImage(named: imageName)
            CuratorTitlelbl.text = title
    }

}
