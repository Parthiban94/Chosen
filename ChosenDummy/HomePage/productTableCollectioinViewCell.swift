//
//  productTableCollectioinViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 20/03/26.
//

import UIKit
import SDWebImage

class productTableCollectioinViewCell: UICollectionViewCell {

   
    
    @IBOutlet weak var productImageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        setProductImageView()
        // Initialization code
    }
    
    func setProductImageView(){
        
        productImageView.contentMode = .scaleAspectFill
        productImageView.layer.cornerRadius = 15
        productImageView.clipsToBounds = true
        /*layer.shadowOpacity = 0.2
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 8
        layer.masksToBounds = false*/
    }
    
    override func prepareForReuse() {
            super.prepareForReuse()
            
            // Reset image before reuse
            productImageView.image = UIImage(named: "placeholder")
        }
    
//    func configure(imageUrl: String?) {
//            let placeholder = UIImage(named: "placeholder")
//            
//            guard let urlString = imageUrl,
//                  let url = URL(string: urlString) else {
//                productImageView.image = placeholder
//                return
//            }
//
//            productImageView.sd_setImage(with: url, placeholderImage: placeholder)
//        }
    
    
    /*func configure(imageUrl: String) {
            
            guard let url = URL(string: imageUrl) else {
                print("Invalid URL:", imageUrl)
                return
            }
            
            print("Loading Image:", imageUrl)
            
            productImageView.sd_setImage(
                with: url,
                placeholderImage: UIImage(named: "placeholder")
            )
        }*/
    
    func configure(imageUrl: String) {

        print("product Image URL:", imageUrl)

        guard let url = URL(string: imageUrl), !imageUrl.isEmpty else {
            print("Invalid URL:", imageUrl)
            return
        }

        productImageView.sd_setImage(with: url)
    }

}



