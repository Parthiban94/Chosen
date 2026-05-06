//
//  HeaderCollectionViewCell.swift
//  ChosenDummy
//
//  Created by HTS-MACAir2345 on 25/02/26.
//

import UIKit
import SDWebImage

class HeaderCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var headerStackView: UIStackView!
    
    @IBOutlet weak var headerImageLabel: UILabel!
    
    @IBOutlet weak var headerImageView: UIImageView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        setImageView()
        
    }
    
    func setImageView(){
        
        headerImageView.contentMode = .scaleAspectFill
        headerImageView.layer.cornerRadius = 15
        headerImageView.clipsToBounds = true
        headerImageLabel.numberOfLines = 1
        headerImageLabel.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        headerImageLabel.textColor = UIColor.black.withAlphaComponent(0.8)
    }
    
    func configure(imageUrl: String) {
            
            guard let url = URL(string: imageUrl) else {
                print("Invalid URL:", imageUrl)
                return
            }
            
            print("Loading Image:", imageUrl)
            
            headerImageView.sd_setImage(
                with: url,
                placeholderImage: UIImage(named: "placeholder")
            )
    }

}

