//
//  CuratorChoiceTableViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 17/04/26.
//

import UIKit

class CuratorChoiceTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var curatorsLabel: UILabel!
    
    @IBOutlet weak var CuratorCollectionView: UICollectionView!
    
    var curatorChoices: [CuratorChoice] = []

    override func awakeFromNib() {
        super.awakeFromNib()
        
        setImageView()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setImageView(){
        
        curatorsLabel.text = "CURATOR'S CHOICE"
        curatorsLabel.font = UIFont.boldSystemFont(ofSize: 20)
        
        CuratorCollectionView.delegate = self
        CuratorCollectionView.dataSource = self
        
        CuratorCollectionView.register(
            UINib(nibName: "CuratorChoiceCollectionViewCell", bundle: nil),
            forCellWithReuseIdentifier: "CuratorChoiceCollectionViewCell"
        )
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 15
        
        CuratorCollectionView.collectionViewLayout = layout
        CuratorCollectionView.showsHorizontalScrollIndicator = false
        
        CuratorCollectionView.decelerationRate = .fast
    }
    
    func configure(data: [CuratorChoice]){
        print("curatorchoice count:", data.count)
        self.curatorChoices = data
        CuratorCollectionView.reloadData()
    }
    
    
}

extension CuratorChoiceTableViewCell: UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        return curatorChoices.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CuratorChoiceCollectionViewCell", for: indexPath) as! CuratorChoiceCollectionViewCell
        
        let item = curatorChoices[indexPath.row]
        //cell.configure(imageName: item.curatorImages)
        cell.configure(imageName: item.curatorImages, title: item.curatorLabel)

        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView,
                            layout collectionViewLayout: UICollectionViewLayout,
                            sizeForItemAt indexPath: IndexPath) -> CGSize {
            
            return CGSize(width: 200, height: 300)
    }
}


