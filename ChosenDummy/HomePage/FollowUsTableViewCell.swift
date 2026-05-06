//
//  FollowUsTableViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 22/04/26.
//

import UIKit

class FollowUsTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var FollowUsTitlelbl: UILabel!
    @IBOutlet weak var facebookBtn: UIButton!
    @IBOutlet weak var instagramBtn: UIButton!
    @IBOutlet weak var twitterBtn: UIButton!
    @IBOutlet weak var pinterstBtn: UIButton!
    @IBOutlet weak var callBtn: UIButton!
    @IBOutlet weak var youtubeBtn: UIButton!
    @IBOutlet weak var gmailBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        SetImageBtn()
        
        facebookBtn.layer.cornerRadius = 10
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func SetImageBtn(){
        
        FollowUsTitlelbl.text = "Follow Us"
        FollowUsTitlelbl.textAlignment = .center
        
        facebookBtn.setImage(
            UIImage(named: "facebook")?.withRenderingMode(.alwaysOriginal),
            for: .normal)
        facebookBtn.imageView?.contentMode = .scaleAspectFit
        
        instagramBtn.setImage(UIImage(named: "instagram")?.withRenderingMode(.alwaysOriginal), for: .normal)
        instagramBtn.imageView?.contentMode = .scaleAspectFit
        
        twitterBtn.setImage(UIImage(named: "twitter")?.withRenderingMode(.alwaysOriginal), for: .normal)
        twitterBtn.imageView?.contentMode = .scaleAspectFit
        
        pinterstBtn.setImage(UIImage(named: "pinterst")?.withRenderingMode(.alwaysOriginal), for: .normal)
        pinterstBtn.imageView?.contentMode = .scaleAspectFit
        
        callBtn.setImage(UIImage(named: "call")?.withRenderingMode(.alwaysOriginal), for: .normal)
        callBtn.imageView?.contentMode = .scaleAspectFit
        
        youtubeBtn.setImage(UIImage(named: "youtube")?.withRenderingMode(.alwaysOriginal), for: .normal)
        youtubeBtn.imageView?.contentMode = .scaleAspectFit
        
        gmailBtn.setImage(UIImage(named: "gmail")?.withRenderingMode(.alwaysOriginal), for: .normal)
        gmailBtn.imageView?.contentMode = .scaleAspectFit

        
    }
    
    
    @IBAction func facebookButton(_ sender: Any) {
        
        showToast(message: "facebook successfully open")

        if let url = URL(string: "https://www.facebook.com/share/1DeaTR9G1G/") {
                UIApplication.shared.open(url)
            }
        
        //        let nextviewController = facebookViewController()
//        self.navigationcontroller?.pushViewController(nextviewController, animated: true)
        
        
    }
    
    @IBAction func youtubeButton(_ sender: Any) {
        
        showToast(message: "youtube successfully open")

        if let url = URL(string: "https://www.youtube.com/@CHOSENbyDermatology"){
            
            UIApplication.shared.open(url)
        }
    }
    
    @IBAction func instagramButton(_ sender: Any) {
        
        showToast(message: "instagram successfully open")

        if let url = URL(string: "https://www.instagram.com/chosen_by_dermatology/"){
            UIApplication.shared.open(url)
        }
    }
    
    @IBAction func twitterButton(_ sender: Any) {
        showToast(message: "twitter successfully open")
    }
    
    @IBAction func pinterstButton(_ sender: Any) {
        showToast(message: "pinterst successfully open")
    }
    
    @IBAction func GmailButton(_ sender: Any) {
        showToast(message: "gmail successfully open")
    }
    
    @IBAction func callButton(_ sender: Any) {
        showToast(message: "call number successfully open")
    }
    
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

