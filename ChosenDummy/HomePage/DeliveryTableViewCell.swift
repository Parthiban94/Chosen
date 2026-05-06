
import UIKit
import Lottie

class DeliveryTableViewCell: UITableViewCell {
    
    @IBOutlet weak var DeliveryAnimationView1: UIView!
    @IBOutlet weak var DeliveryAnimationView2: UIView!
    @IBOutlet weak var DeliveryAnimationView3: UIView!
    
    @IBOutlet weak var DeliveryTitleLbl1: UILabel!
    @IBOutlet weak var DeliveryTitleLbl2: UILabel!
    @IBOutlet weak var DeliveryTitleLbl3: UILabel!
        
    override func awakeFromNib() {
        super.awakeFromNib()
        
        DeliveryTitleLbl1.numberOfLines = 0
        DeliveryTitleLbl2.numberOfLines = 0
        DeliveryTitleLbl3.numberOfLines = 0
        
        DeliveryTitleLbl1.textAlignment = .center
        DeliveryTitleLbl2.textAlignment = .center
        DeliveryTitleLbl3.textAlignment = .center
        
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configure(data: [DeliverySection]) {
            
            guard data.count >= 3 else { return }
            
            DeliveryTitleLbl1.text = data[0].sectionTitle
            DeliveryTitleLbl2.text = data[1].sectionTitle
            DeliveryTitleLbl3.text = data[2].sectionTitle
            
            playAnimation(name: data[0].sectionAnimatiion, in: DeliveryAnimationView1)
            playAnimation(name: data[1].sectionAnimatiion, in: DeliveryAnimationView2)
            playAnimation(name: data[2].sectionAnimatiion, in: DeliveryAnimationView3)
    }
    
    private func playAnimation(name: String, in container: UIView) {
            
            
            let animationView = LottieAnimationView(name: name)
            animationView.frame = container.bounds
            animationView.contentMode = .scaleAspectFit
            animationView.loopMode = .loop
            animationView.play()
            
            container.addSubview(animationView)
    }

}

