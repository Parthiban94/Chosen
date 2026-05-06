//
//  hairCareTableViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 31/03/26.
//

import UIKit

class hairCareTableViewCell: UITableViewCell {

    @IBOutlet weak var hairCareCollectionView: UICollectionView!
    
    
    @IBOutlet weak var haiirCareView: UIView!
    @IBOutlet weak var hairCairTitleLabel: UILabel!
    
    @IBOutlet weak var haircareArrowBtn: UIButton!
    
    var haircares: [HairCare] = []
    var arrowAction: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setUIView()
        setImageView()
        
        // Initialization
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setUIView(){
        
        hairCairTitleLabel.text = "HAIR CARE"
        hairCairTitleLabel.font = UIFont.boldSystemFont(ofSize: 20)
        
        /*let config = UIImage.SymbolConfiguration(pointSize: 18, weight: .bold)
        let arrowImage = UIImage(systemName: "chevron.right", withConfiguration: config)
        
        haircareArrowBtn.setImage(arrowImage, for: .normal)
        haircareArrowBtn.tintColor = .black
        haircareArrowBtn.contentHorizontalAlignment = .right
        haircareArrowBtn.imageView?.contentMode = .scaleAspectFit
        haircareArrowBtn.imageView?.contentMode = .scaleAspectFit*/
        
        haircareArrowBtn.setImage(UIImage(named: "chevron_right"), for: .normal)
        haircareArrowBtn.imageView?.contentMode = .scaleAspectFit
        haircareArrowBtn.contentHorizontalAlignment = .right
        
    }
    
    func setImageView(){
        
        hairCareCollectionView.delegate = self
        hairCareCollectionView.dataSource = self
        
        hairCareCollectionView.register(
            UINib(nibName: "hairCareTableCollectionViewCell", bundle: nil),
            forCellWithReuseIdentifier: "hairCareTableCollectionViewCell"
        )
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 20
        
        hairCareCollectionView.collectionViewLayout = layout
        hairCareCollectionView.showsHorizontalScrollIndicator = false
        
        hairCareCollectionView.decelerationRate = .fast

    }
    
    override func layoutSubviews() {
            super.layoutSubviews()
            
            guard let layout = hairCareCollectionView.collectionViewLayout as? UICollectionViewFlowLayout else { return }
            
            let padding: CGFloat = 12
            let spacing: CGFloat = 18
            
            let totalSpacing = padding + spacing + padding
                      
            let width = (hairCareCollectionView.frame.width - totalSpacing) / 2
            //let width = (hairCareCollectionView.frame.width - (16 + 12 + 16)) / 2

            layout.itemSize = CGSize(width: width, height: 260)
            layout.sectionInset = UIEdgeInsets(top: 5, left: padding, bottom: 5, right: padding)
            
            layout.invalidateLayout()
    }
    
    func configure(data: [HairCare]){
        print("HairCare count:", data.count)
        self.haircares = data
        hairCareCollectionView.reloadData()
    }
    
    @IBAction func hairCairArrowButton(_ sender: Any) {
        
        //print("Arrow Clicked")
        arrowAction?()
        //let nextviewController = haircareViewController()
       // self.inputViewController?.navigationController?.pushViewController(nextviewController, animated: true)
    }
    
}
    

extension hairCareTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        let extraCount = min(3, haircares.count)
        return haircares.count + extraCount
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = hairCareCollectionView.dequeueReusableCell(withReuseIdentifier: "hairCareTableCollectionViewCell", for: indexPath) as! hairCareTableCollectionViewCell
        
        //let haircare = haircares[indexPath.item]
        //cell.configure(imageUrl: haircare.imageUrl)
        //cell.configure(data: haircares[indexPath.item])
        
        var extraCount = min(3, haircares.count)
        
        let index: Int
        if indexPath.row < haircares.count {
            index = indexPath.row
        }else{
            index = indexPath.row - haircares.count
        }
        
        let haircare = haircares[index]
        cell.configure(data: haircare)
        
        cell.layer.cornerRadius = 10
        return cell
    }
    
    /*func collectionView(_ collectionView: UICollectionView,
                       layout collectionViewLayout: UICollectionViewLayout,
                       sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: 230, height: 250)
    }*/
    
    
}

    

/*func setImageView(){
    
    hairCairTitleLabel.text = "HAIR CARE"
    hairCairTitleLabel.font = UIFont.boldSystemFont(ofSize: 20)
    
    hairCareCollectionView.delegate = self
    hairCareCollectionView.dataSource = self
    
    
    
    hairCareCollectionView.register(UINib(nibName: "hairCareTableCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "hairCareTableCollectionViewCell")
    
    let layout = UICollectionViewFlowLayout()
    layout.scrollDirection = .horizontal
              
    layout.minimumLineSpacing = 12
    layout.sectionInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
            
    hairCareCollectionView.collectionViewLayout = layout
    hairCareCollectionView.showsHorizontalScrollIndicator = false
    
   /* if let layout = hairCareCollectionView.collectionViewLayout as? UICollectionViewFlowLayout{
        
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
    }
    hairCareCollectionView.showsHorizontalScrollIndicator = false*/
}*/
