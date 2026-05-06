//
//  firstTableViewCell.swift
//  ChosenDummy
//
//  Created by HTS-MACAir2345 on 24/02/26.
//

import UIKit

class firstTableViewCell: UITableViewCell {
    
    //@IBOutlet weak var imgView: UIImageView!
    
    @IBOutlet weak var headerCollectionView: UICollectionView!
    
    var sliders: [Slider] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        SetImageView()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
    func SetImageView(){
        
        headerCollectionView.delegate = self
        headerCollectionView.dataSource = self
        headerCollectionView.register(UINib(nibName: "HeaderCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "imageCell")
        
            
        if let layout = headerCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 10
            layout.minimumInteritemSpacing = 10
        }
        headerCollectionView.showsHorizontalScrollIndicator = false

    }
    
    func configure(data: [Slider]){
        self.sliders = data
        headerCollectionView.reloadData()
    }
}

extension firstTableViewCell: UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        let extraCount = min(3, sliders.count)
        return sliders.count + extraCount
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = headerCollectionView.dequeueReusableCell(withReuseIdentifier: "imageCell", for: indexPath) as! HeaderCollectionViewCell
        
        var extraCount = min(3, sliders.count)
        
        let index: Int
        if indexPath.row < sliders.count {
            index = indexPath.row
        }else{
            index = indexPath.row - sliders.count
        }
        
        let slider = sliders[index]
        cell.configure(imageUrl: slider.imageUrl)
        
        cell.headerImageLabel.text = slider.title
        
        cell.layer.cornerRadius = 10
        return cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        //let width = (collectionView.frame.width - 20) / 3
        return CGSize(width: 90, height: 120)
    }
    

}


