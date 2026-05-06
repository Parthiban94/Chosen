//
//  hairCareTableCollectionViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 31/03/26.
//

import UIKit

class hairCareTableCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var haircareStackview: UIStackView!
    @IBOutlet weak var haircareImageView: UIImageView!
    @IBOutlet weak var haircareTitleLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var addcartButton: UIButton!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
       
        haircareImageView.layer.cornerRadius = 15
        layer.shadowOpacity = 0.2
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 20
        layer.masksToBounds = false
        // Initialization code
    }
    
    @IBAction func hairCareAddcartBtn(_ sender: Any) {
        
    }
    /*func configure(imageUrl: String) {

        print("product Image URL:", imageUrl)

        guard let url = URL(string: imageUrl), !imageUrl.isEmpty else {
            print("Invalid URL:", imageUrl)
            return
        }
        haircareImageView.sd_setImage(with: url)

    }*/
    
//    func configure(imageUrl: String) {
//            
//            guard let url = URL(string: imageUrl) else {
//                print("Invalid URL:", imageUrl)
//                return
//            }
//            
//            print("Loading Image:", imageUrl)
//            
//        haircareImageView.sd_setImage(
//                with: url,
//                placeholderImage: UIImage(named: "placeholder")
//            )
//    }
    
    func configurePlaceholder() {
        haircareImageView.image = UIImage(named: "placeholder") // or nil
    }
    
    func configure(data: HairCare) {
        
        //haircareLabel.text = data.name
        //priceLabel.text = data.price
        
        haircareTitleLabel.text = data.title
        priceLabel.text = "Rs. 3999"
        
        haircareImageView.sd_setImage(with: URL(string: data.imageUrl))
    }
    
    @IBAction func addCartButton(_ sender: Any) {
        
        showToast(message: "Added to Cart")
    }
    
}


extension hairCareTableCollectionViewCell{
    
    func showToast(message: String) {
        
        let toastLabel = UILabel()
        toastLabel.text = message
        toastLabel.textAlignment = .center
        toastLabel.font = UIFont.systemFont(ofSize: 14)
        toastLabel.textColor = .white
        toastLabel.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        toastLabel.numberOfLines = 0
        toastLabel.alpha = 0
        toastLabel.layer.cornerRadius = 10
        toastLabel.clipsToBounds = true
        
        // Limit max width (smaller than before)
        let maxWidth: CGFloat = self.contentView.frame.width * 0.7
        
        let size = toastLabel.sizeThatFits(
            CGSize(width: maxWidth, height: CGFloat.greatestFiniteMagnitude)
        )
        
        let width = min(size.width + 20, maxWidth)
        let height = size.height + 16
        
        // Center horizontally
        let x = (self.contentView.frame.width - width) / 2
        
        toastLabel.frame = CGRect(
            x: x,
            y: self.contentView.frame.height - 60,
            width: width,
            height: height
        )
        
        self.contentView.addSubview(toastLabel)
        
        UIView.animate(withDuration: 0.3, animations: {
            toastLabel.alpha = 1
        }) { _ in
            UIView.animate(withDuration: 0.3,
                           delay: 2.0,
                           options: .curveEaseOut,
                           animations: {
                toastLabel.alpha = 0
            }) { _ in
                toastLabel.removeFromSuperview()
            }
        }
    }
}
