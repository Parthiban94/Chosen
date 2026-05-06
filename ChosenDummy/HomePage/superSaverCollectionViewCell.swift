//
//  superSaverCollectionViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 14/04/26.
//

import UIKit

class superSaverCollectionViewCell: UICollectionViewCell {
    
    
    @IBOutlet weak var SuperSaverImageView: UIImageView!
    
    @IBOutlet weak var SuperSaverTitleLbl: UILabel!
    
    @IBOutlet weak var superSaverAddCartBtn: UIButton!
    
    @IBOutlet weak var SuperSaverPricelbl: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        SuperSaverImageView.layer.cornerRadius = 15
        contentView.clipsToBounds = false
        self.clipsToBounds = false
        SuperSaverImageView.isUserInteractionEnabled = true

        //setupOfferUI()
        // Initialization code
    }
    
    
    @IBAction func supersaverButton(_ sender: Any) {
        showToast(message: "Added to Cart")
    }
    
    func configure(data: SuperSaver) {
        
        //haircareLabel.text = data.name
        //priceLabel.text = data.price
        
        SuperSaverTitleLbl.text = data.title
        SuperSaverPricelbl.text = "Rs. 3999"
        
        SuperSaverImageView.sd_setImage(with: URL(string: data.imageUrl))
        //offerLabel.text = "OFFER \(data.offer)%"

    }
    

}

extension superSaverCollectionViewCell{
    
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
