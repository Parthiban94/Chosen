//
//  faceSerumCollectionViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 13/04/26.
//

import UIKit

class faceSerumCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var faceSerumButton: UIButton!
    
    @IBOutlet weak var faceSerumImage: UIImageView!
    
    @IBOutlet weak var faceSerumTitle: UILabel!
    @IBOutlet weak var faceSerumPrice: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        faceSerumImage.layer.cornerRadius = 15
        contentView.clipsToBounds = false
        self.clipsToBounds = false
        
        layer.shadowOpacity = 0.2
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 8
        layer.masksToBounds = false
        
        // Initialization code
    }
    
    
    
    
    func configurePlaceholder() {
        faceSerumImage.image = UIImage(named: "placeholder") // or nil
    }
    
    func configure(data: FaceSerum) {
        
        //haircareLabel.text = data.name
        //priceLabel.text = data.price
        
        faceSerumTitle.text = data.title
        faceSerumPrice.text = "Rs. 3999"
        
        faceSerumImage.sd_setImage(with: URL(string: data.imageUrl))
    }
    
    @IBAction func faceSerumBtn(_ sender: Any) {
        showToast(message: "Added to Cart")
    }

}

extension faceSerumCollectionViewCell{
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
