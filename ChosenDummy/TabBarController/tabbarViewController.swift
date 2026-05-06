//
//  tabbarViewController.swift
//  ChosenDummy
//
//  Created by HTS-MACAir2345 on 13/02/26.
//

import UIKit

class tabbarViewController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setViewControllers()
        self.navigationController?.navigationBar.isHidden = true

        // Do any additional setup after loading the view.
    }
    
    func setViewControllers(){
        
        
        let homeVc = HomeScreenViewController()
        let homeColor = UIColor(hex: "#796A21")
        let homeImage = UIImage(systemName: "house")?
            .withTintColor(homeColor, renderingMode: .alwaysOriginal)
        let homeSelectedImage = UIImage(systemName: "house.fill")?
            .withTintColor(homeColor, renderingMode: .alwaysOriginal)
        homeVc.tabBarItem = UITabBarItem(title: nil,
                                         image: homeImage,
                                         selectedImage: homeSelectedImage)
        
        let favouriteVc = favouriteViewController()
        let favouriteColor = UIColor(hex: "#796A21")
        let favouriteImage = UIImage(systemName: "heart")?
            .withTintColor(favouriteColor, renderingMode: .alwaysOriginal)
        let favouriteSelectedImage = UIImage(systemName: "heart.fill")?
            .withTintColor(favouriteColor, renderingMode: .alwaysOriginal)
        favouriteVc.tabBarItem = UITabBarItem(title: nil,
                                         image: favouriteImage,
                                         selectedImage: favouriteSelectedImage)
        
        let searchVc = searchViewController()
        let searchColor = UIColor(hex: "#796A21")
        let searchImage = UIImage(systemName: "magnifyingglass")?.withTintColor(searchColor, renderingMode: .alwaysOriginal)
        let searchSelectedImage = UIImage(systemName: "magnifyingglass")?.withTintColor(searchColor, renderingMode: .alwaysOriginal)
        
        searchVc.tabBarItem = UITabBarItem(title: nil, image: searchImage, selectedImage: searchSelectedImage)
        
        //let SearchVc = createVc(color: .white, image: "magnifyingglass", SelectedImage: "magnifyingglass")
        
        
        
        let categoryVc = CategoryViewController()
        let categoryColor = UIColor(hex: "#796A21")
        let categoryImage = UIImage(systemName: "square.grid.2x2")?.withTintColor(categoryColor, renderingMode: .alwaysOriginal)
        let categorySelectedImage = UIImage(systemName: "square.grid.2x2")?.withTintColor(categoryColor, renderingMode: .alwaysOriginal)
        
        categoryVc.tabBarItem = UITabBarItem(title: nil, image: categoryImage, selectedImage: categorySelectedImage)
    
    //let categoryVc = createVc(color: .white, image: "square.grid.2x2", SelectedImage: "square.grid.2x2.fill")
        
        let bagVc = bagViewController()
        let bagColor = UIColor(hex: "796A21")
        let bagImage = UIImage(systemName: "bag")?.withTintColor(bagColor, renderingMode: .alwaysOriginal)
        let bagSelectedImage = UIImage(systemName: "bag.fill")?.withTintColor(bagColor, renderingMode: .alwaysOriginal)
        
        bagVc.tabBarItem = UITabBarItem(title: nil, image: bagImage, selectedImage: bagSelectedImage)
        
        
       // let bagVc = createVc(color: .white, image: "bag", SelectedImage: "bag.fill")
        
        //viewControllers.tintColor = .black
        
       viewControllers = [homeVc, categoryVc, searchVc, favouriteVc, bagVc]
        
    }
    
    
    
    func createVc(color: UIColor,
                  image: String,
                  SelectedImage: String) -> UIViewController{
        
        let vc = UIViewController()
        vc.view.backgroundColor = color
    
        vc.tabBarItem = UITabBarItem(title: nil, image: UIImage(systemName: image), selectedImage: UIImage(systemName: SelectedImage))
        
        return vc
        
    }

    
}

extension UIColor {
    convenience init(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")
        
        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)
        
        let r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let b = CGFloat(rgb & 0x0000FF) / 255.0
        
        self.init(red: r, green: g, blue: b, alpha: 1.0)
    }
}




