//
//  BlogTableViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 20/04/26.
//

import UIKit

class BlogTableViewCell: UITableViewCell {
    
    var blogImages: [Blog] = []
    
    
    @IBOutlet weak var blogCollectionView: UICollectionView!
    @IBOutlet weak var blogLabel: UILabel!
    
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
        
        blogLabel.text = "BLOG"
        blogLabel.font = UIFont.boldSystemFont(ofSize: 20)
        
        blogCollectionView.delegate = self
        blogCollectionView.dataSource = self
        
        blogCollectionView.register(UINib(nibName: "BlogCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "BlogCollectionViewCell")
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 12
        
        blogCollectionView.collectionViewLayout = layout
        blogCollectionView.showsHorizontalScrollIndicator = false
        
        blogCollectionView.decelerationRate = .fast

    }
    
    func configure(data: [Blog]){
        print("blogimages count:", data.count)
        self.blogImages = data
        blogCollectionView.reloadData()
    }
    
}


extension BlogTableViewCell: UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return blogImages.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BlogCollectionViewCell", for: indexPath) as! BlogCollectionViewCell
        
        let item = blogImages[indexPath.row]
        cell.configure(imageName: item.blogImages)
        
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView,
                            layout collectionViewLayout: UICollectionViewLayout,
                            sizeForItemAt indexPath: IndexPath) -> CGSize {
            
            return CGSize(width: 220, height: 300)
    }
    
}
