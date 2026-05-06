//
//  faceSerumTableViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 13/04/26.
//

import UIKit

class faceSerumTableViewCell: UITableViewCell{
    
    @IBOutlet weak var faceSerumCollectioinView: UICollectionView!
    
    @IBOutlet weak var faceSerumLabel: UILabel!
    
    @IBOutlet weak var faceSerumBtn: UIButton!
    
    var faceserums: [FaceSerum] = []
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
        
        faceSerumLabel.text = "FACE SERUM"
        faceSerumLabel.font = UIFont.boldSystemFont(ofSize: 20)
        
//        let config = UIImage.SymbolConfiguration(pointSize: 18, weight: .bold)
//        let arrowImage = UIImage(systemName: "chevron.right", withConfiguration: config)
//        
//        faceSerumBtn.setImage(arrowImage, for: .normal)
//        faceSerumBtn.tintColor = .black
//        faceSerumBtn.contentHorizontalAlignment = .right
//        faceSerumBtn.imageView?.contentMode = .scaleAspectFit
//        faceSerumBtn.imageView?.contentMode = .scaleAspectFit
        
        faceSerumBtn.setImage(UIImage(named: "chevron_right"), for: .normal)
        faceSerumBtn.imageView?.contentMode = .scaleAspectFit
        faceSerumBtn.contentHorizontalAlignment = .right
    }
    
    func setImageView(){
        
        faceSerumCollectioinView.delegate = self
        faceSerumCollectioinView.dataSource = self
        
        faceSerumCollectioinView.register(
            UINib(nibName: "faceSerumCollectionViewCell", bundle: nil),
            forCellWithReuseIdentifier: "faceSerumCollectionViewCell"
        )
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 20
        
        faceSerumCollectioinView.collectionViewLayout = layout
        faceSerumCollectioinView.showsHorizontalScrollIndicator = false
        faceSerumCollectioinView.decelerationRate = .fast
    }
    
    
    override func layoutSubviews() {
            super.layoutSubviews()
            
            guard let layout = faceSerumCollectioinView.collectionViewLayout as? UICollectionViewFlowLayout else { return }
            
            let padding: CGFloat = 12
            let spacing: CGFloat = 18
            
            let totalSpacing = padding + spacing + padding
                      
            let width = (faceSerumCollectioinView.frame.width - totalSpacing) / 2
            //let width = (hairCareCollectionView.frame.width - (16 + 12 + 16)) / 2

            layout.itemSize = CGSize(width: width, height: 280)
            layout.sectionInset = UIEdgeInsets(top: 5, left: padding, bottom: 5, right: padding)
            
            layout.invalidateLayout()
    }
    
    func configure(data: [FaceSerum]){
        print("faceserum count:", data.count)
        self.faceserums = data
        faceSerumCollectioinView.reloadData()
    }
    
    
    @IBAction func faceSerumButton(_ sender: Any) {
        
        arrowAction?()
    }
    
}


extension faceSerumTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        let extraCount = min(3, faceserums.count)
        return faceserums.count + extraCount
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = faceSerumCollectioinView.dequeueReusableCell(withReuseIdentifier: "faceSerumCollectionViewCell", for: indexPath) as! faceSerumCollectionViewCell
        
        var extraCount = min(3, faceserums.count)
        
        let index: Int
        if indexPath.row < faceserums.count {
            index = indexPath.row
        }else{
            index = indexPath.row - faceserums.count
        }
        
        let faceSerum = faceserums[index]
        cell.configure(data: faceSerum)
        
        cell.layer.cornerRadius = 10
        return cell
    }
}

/*extension faceSerumTableViewCell: UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView,
                       layout collectionViewLayout: UICollectionViewLayout,
                       sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: 180, height: 250)
    }
}*/

