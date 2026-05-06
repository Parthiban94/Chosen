//
//  BlogCollectionViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 20/04/26.
//

import UIKit

class BlogCollectionViewCell: UICollectionViewCell {
    
    
    @IBOutlet weak var blogImageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func configure(imageName: String){
            blogImageView.image = UIImage(named: imageName)
    }


}
