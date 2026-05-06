//
//  productTableViewCell.swift
//  ChosenDummy
//
//  Created by HTS-0078 on 20/03/26.
//

import UIKit

class productTableViewCell: UITableViewCell {

    @IBOutlet weak var productTableCollectionView: UICollectionView!
    
    var products: [Product] = []
    var originalProducts: [Product] = []
 
    override func awakeFromNib() {
        super.awakeFromNib()
        SetImageView()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func SetImageView(){
        
        productTableCollectionView.delegate = self
        productTableCollectionView.dataSource = self
        productTableCollectionView.register(UINib(nibName: "productTableCollectioinViewCell", bundle: nil), forCellWithReuseIdentifier: "productTableCollectioinViewCell")
        
            
        if let layout = productTableCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            //layout.collectionView?.isPagingEnabled = true
            layout.minimumLineSpacing = 10
            layout.minimumInteritemSpacing = 10
        }
        productTableCollectionView.showsHorizontalScrollIndicator = false
        productTableCollectionView.clipsToBounds = false
        productTableCollectionView.decelerationRate = .fast
        

    }
    
    var isInitialScrollDone = false

    override func layoutSubviews() {
        super.layoutSubviews()
        
        guard let collectionView = productTableCollectionView else { return }
        
        // 🔥 1. Update layout item size dynamically (recommended)
        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            
            let cellWidth: CGFloat = 250
            let cellHeight: CGFloat = collectionView.frame.height
            
            layout.itemSize = CGSize(width: cellWidth, height: cellHeight)
            layout.minimumLineSpacing = 16
        }
        
        // 🔥 2. Side preview (left & right visible)
        let inset = (collectionView.frame.width - 250) / 2
        collectionView.contentInset = UIEdgeInsets(top: 0, left: inset, bottom: 0, right: inset)
        
        // 🔥 3. Force layout update before scrolling
        collectionView.layoutIfNeeded()
        
        // 🔥 4. Safe initial scroll (ONLY ONCE)
        if !isInitialScrollDone && products.count > 0 {
            
            isInitialScrollDone = true
            
            let middleIndex = products.count / 2
            
            // Safety check
            guard middleIndex < products.count else { return }
            
            DispatchQueue.main.async {
                collectionView.scrollToItem(
                    at: IndexPath(item: middleIndex, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }
        }
    }
    
    func configure(data: [Product]) {
        self.originalProducts = data
        self.products = data + data + data
        
        self.isInitialScrollDone = false
        
        DispatchQueue.main.async {
            self.productTableCollectionView.reloadData()
        }
    }
    
    /*override func layoutSubviews() {
            super.layoutSubviews()
        
            let inset = (productTableCollectionView.frame.width - 250) / 2
            productTableCollectionView.contentInset = UIEdgeInsets(top: 0, left: inset, bottom: 0, right: inset)
        }*/
    
    /*func configure(data: [Product]) {
            self.products = data
            productTableCollectionView.reloadData()
        }*/
    
}


extension productTableViewCell: UICollectionViewDelegate,UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return products.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = productTableCollectionView.dequeueReusableCell(withReuseIdentifier: "productTableCollectioinViewCell", for: indexPath) as! productTableCollectioinViewCell
        
        let product = products[indexPath.item]
        cell.configure(imageUrl: product.imageUrl)
        //cell.productImageView.image = UIImage(named: images[indexPath.row])

        return cell
    }
    
}

extension productTableViewCell: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        
       // return CGSize(width: 220, height: 260)
        return CGSize(width: 250, height: 320)
    }
}

//zoom image
extension productTableViewCell {
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
        let centerX = scrollView.contentOffset.x + scrollView.frame.width / 2
        
        for cell in productTableCollectionView.visibleCells {
            
            let distance = abs(centerX - cell.center.x)
            let scale = max(0.85, 1 - (distance / scrollView.frame.width))
            
            cell.transform = CGAffineTransform(scaleX: scale, y: scale)
        }
    }
}

//snap to center
extension productTableViewCell {
    
    func scrollViewWillEndDragging(_ scrollView: UIScrollView,
                                   withVelocity velocity: CGPoint,
                                   targetContentOffset: UnsafeMutablePointer<CGPoint>) {
        
        let layout = productTableCollectionView.collectionViewLayout as! UICollectionViewFlowLayout
        
        let cellWidthWithSpacing = 250 + layout.minimumLineSpacing
        
        let index = round((targetContentOffset.pointee.x + scrollView.contentInset.left) / cellWidthWithSpacing)
        //let index = round(targetContentOffset.pointee.x / cellWidthWithSpacing)

        targetContentOffset.pointee = CGPoint(
            x: index * cellWidthWithSpacing - scrollView.contentInset.left,
            //x: index * cellWidthWithSpacing,
            y: 0
        )
    }
}

//images infinite loop
extension productTableViewCell {
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        adjustInfiniteScroll()
    }
    
    func scrollViewDidEndDragging(_ scrollView: UIScrollView,
                                 willDecelerate decelerate: Bool) {
        if !decelerate {
            adjustInfiniteScroll()
        }
    }
    
    func adjustInfiniteScroll() {
        
        let visibleIndex = getCenterIndex()
        
        let total = products.count
        let oneSet = total / 3
        
        if visibleIndex < oneSet {
            let newIndex = visibleIndex + oneSet
            
            productTableCollectionView.scrollToItem(
                at: IndexPath(item: newIndex, section: 0),
                at: .centeredHorizontally,
                animated: false
            )
        }
        else if visibleIndex >= oneSet * 2 {
            let newIndex = visibleIndex - oneSet
            
            productTableCollectionView.scrollToItem(
                at: IndexPath(item: newIndex, section: 0),
                at: .centeredHorizontally,
                animated: false
            )
        }
    }
    
    func getCenterIndex() -> Int {
        
        let centerPoint = CGPoint(
            x: productTableCollectionView.contentOffset.x + productTableCollectionView.frame.width / 2,
            y: productTableCollectionView.frame.height / 2
        )
        
        if let indexPath = productTableCollectionView.indexPathForItem(at: centerPoint) {
            return indexPath.item
        }
        return 0
    }
}
