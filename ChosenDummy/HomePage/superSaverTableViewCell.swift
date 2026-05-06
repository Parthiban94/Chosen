//
//  superSaverTableViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 14/04/26.
//

import UIKit

class superSaverTableViewCell: UITableViewCell {

    @IBOutlet weak var superSaverCollectionView: UICollectionView!
    
    @IBOutlet weak var superSaverBtn: UIButton!
    @IBOutlet weak var superSaverHeadlabel: UILabel!
    
    var superSavers: [SuperSaver] = []
    var arrowAction: (() -> Void)?

    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        setUIView()
        setImageView()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setUIView(){
        superSaverHeadlabel.text = "SUPER SAVER"
        superSaverHeadlabel.font = UIFont.boldSystemFont(ofSize: 20)
        
        superSaverBtn.setImage(UIImage(named: "chevron_right"), for: .normal)
        superSaverBtn.imageView?.contentMode = .scaleAspectFit
        superSaverBtn.contentHorizontalAlignment = .right
    }
    
    func setImageView(){
        superSaverCollectionView.delegate = self
        superSaverCollectionView.dataSource = self
        
        superSaverCollectionView.register(
            UINib(nibName: "superSaverCollectionViewCell", bundle: nil),
            forCellWithReuseIdentifier: "superSaverCollectionViewCell"
        )
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 20
        
        superSaverCollectionView.collectionViewLayout = layout
        superSaverCollectionView.showsHorizontalScrollIndicator = false
        
        superSaverCollectionView.decelerationRate = .fast
    }
    
    override func layoutSubviews() {
            super.layoutSubviews()
            
            guard let layout = superSaverCollectionView.collectionViewLayout as? UICollectionViewFlowLayout else { return }
            
            let padding: CGFloat = 12
            let spacing: CGFloat = 18
            
            let totalSpacing = padding + spacing + padding
                      
            let width = (superSaverCollectionView.frame.width - totalSpacing) / 2
            //let width = (hairCareCollectionView.frame.width - (16 + 12 + 16)) / 2

            layout.itemSize = CGSize(width: width, height: 280)
            layout.sectionInset = UIEdgeInsets(top: 5, left: padding, bottom: 5, right: padding)
            
            layout.invalidateLayout()
    }
    
    func configure(data: [SuperSaver]){
        print("supersaver count:", data.count)
        self.superSavers = data
        superSaverCollectionView.reloadData()
    }
    
    
    @IBAction func superSaverButton(_ sender: Any) {
        arrowAction?()

    }
    
}


extension superSaverTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        let extraCount = min(3, superSavers.count)
        return superSavers.count + extraCount
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = superSaverCollectionView.dequeueReusableCell(withReuseIdentifier: "superSaverCollectionViewCell", for: indexPath) as! superSaverCollectionViewCell
        
        var extraCount = min(3, superSavers.count)
        
        let index: Int
        if indexPath.row < superSavers.count {
            index = indexPath.row
        }else{
            index = indexPath.row - superSavers.count
        }
        
        let superSaver = superSavers[index]
        cell.configure(data: superSaver)
        
        cell.layer.cornerRadius = 10
        return cell
    }
}
