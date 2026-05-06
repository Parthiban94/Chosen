//
//  HomeScreenViewController.swift
//  ChosenDummy
//
//  Created by HTS-MACAir2345 on 16/02/26.
//



import UIKit
import SwiftyJSON
import Lottie


class HomeScreenViewController: UIViewController {
    
    @IBOutlet weak var menuButton: UIButton!
    @IBOutlet weak var logoImageView: UIImageView!
        
    @IBOutlet weak var profileButton: UIButton!
    @IBOutlet weak var HomeTableview: UITableView!
    
    @IBOutlet weak var notificatioinButton: UIButton!
    
    var CuratorProduct: [CuratorChoice] = [
        
        CuratorChoice(curatorImages: "curatorImage1", curatorLabel: "HAIR CARE"),
        CuratorChoice(curatorImages: "curatorImage2", curatorLabel: "LIP BAMP"),
        CuratorChoice(curatorImages: "curatorImage3", curatorLabel: "FACE WASH"),
        CuratorChoice(curatorImages: "curatorImage4", curatorLabel: "SKIN CARE")
        
    ]
    
    var BlogImage: [Blog] = [
        
        Blog(blogImages: "blogImage1"),
        Blog(blogImages: "blogImage2"),
        Blog(blogImages: "blogImage3")
    ]
    
    var DeliveryItemImage: [DeliverySection] = [
        
        DeliverySection(sectionAnimatiion: "Free Shipping", sectionTitle: "Free Shipping\nabove 1000"),
        DeliverySection(sectionAnimatiion: "Pick up", sectionTitle: "Pick up in Store"),
        DeliverySection(sectionAnimatiion: "Delivery Riding", sectionTitle: "Fast Delivery")
    ]
    
    
    var viewModel = HomeViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.navigationBar.isHidden = true

        setubTableview()
        bindViewModel()
        
        viewModel.fetchSliders()
        setupButtons()

    
      //  DebugVm()
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
       // self.navigationController?.navigationBar.isHidden = true
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    func setubTableview(){
        HomeTableview.dataSource = self
        HomeTableview.delegate = self
        
        HomeTableview.rowHeight = UITableView.automaticDimension
        HomeTableview.estimatedRowHeight = 300
        
        HomeTableview.register(UINib(nibName: "firstTableViewCell", bundle: nil), forCellReuseIdentifier: "FirstCell")
        HomeTableview.register(UINib(nibName: "productTableViewCell", bundle: nil), forCellReuseIdentifier: "productTableViewCell")
        HomeTableview.register(UINib(nibName: "hairCareTableViewCell", bundle: nil), forCellReuseIdentifier: "hairCareTableViewCell")
        HomeTableview.register(UINib(nibName: "faceSerumTableViewCell", bundle: nil), forCellReuseIdentifier: "faceSerumTableViewCell")
        HomeTableview.register(UINib(nibName: "superSaverTableViewCell", bundle: nil) , forCellReuseIdentifier: "superSaverTableViewCell")
        HomeTableview.register(UINib(nibName: "CuratorChoiceTableViewCell", bundle: nil), forCellReuseIdentifier: "CuratorChoiceTableViewCell")
        HomeTableview.register(UINib(nibName: "BlogTableViewCell", bundle: nil), forCellReuseIdentifier: "BlogTableViewCell")
        HomeTableview.register(UINib(nibName: "DeliveryTableViewCell", bundle: nil), forCellReuseIdentifier: "DeliveryTableViewCell")
        HomeTableview.register(UINib(nibName: "FollowUsTableViewCell", bundle: nil), forCellReuseIdentifier: "FollowUsTableViewCell")
    }
    
    /*func bindViewModel(){
        viewModel.reloadData = {
            [weak self] in
            self?.HomeTableview.reloadData()
        }
    }*/
    
    func bindViewModel(){
        viewModel.reloadData = { [weak self] in
            DispatchQueue.main.async {
                print("Reload VC Products:", self?.viewModel.products.count ?? 0)
                self?.HomeTableview.reloadData()
            }
        }
    }
    
    @IBAction func menuBtn(_ sender: Any) {
        print("menu button clicked")
    }
    
    
    @IBAction func notificationBtn(_ sender: Any) {
        print("button clicked")
    }
    
    @IBAction func profileBtn(_ sender: Any) {
    }
    
    
    func setupButtons() {
        
        menuButton.setImage(UIImage(named: "menu"), for: .normal)
        menuButton.imageView?.contentMode = .scaleAspectFit
        
        notificatioinButton.setImage(UIImage(named: "bell"), for: .normal)
        //notificatioinButton.imageView?.contentMode = .scaleAspectFit
        
        //let config = UIImage.SymbolConfiguration(pointSize: 18, weight: .medium)

        
        //notificatioinButton.setImage(UIImage(systemName: "bell" , withConfiguration: config), for: .normal)
       // profileButton.setImage(UIImage(systemName: "person", withConfiguration: config), for: .normal)


        profileButton.setImage(UIImage(named: "profile"), for: .normal)
        //profileButton.imageView?.contentMode = .scaleAspectFit

    }
}


extension HomeScreenViewController: UITableViewDelegate, UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 9
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        
        if indexPath.row == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "FirstCell", for: indexPath) as! firstTableViewCell
            
            cell.configure(data: viewModel.sliders)
            return cell
            
        }
        else if indexPath.row == 1 {
            print("VC Products Count:", viewModel.products.count)
            let cell = tableView.dequeueReusableCell(withIdentifier: "productTableViewCell", for: indexPath) as! productTableViewCell
            //cell.titleLabel.text = "First Custom Cell"
            cell.configure(data: viewModel.products)
            return cell
        }
        else if indexPath.row == 2{
            let cell = tableView.dequeueReusableCell(withIdentifier: "hairCareTableViewCell", for: indexPath) as! hairCareTableViewCell
            
            cell.arrowAction = { [weak self] in
                guard let self = self else { return }
                
                let nextVC = haircareViewController()
                self.navigationController?.pushViewController(nextVC, animated: true)
            }
            
            cell.configure(data: viewModel.haircare)
            
            return cell
        }
        else if indexPath.row == 3{
            let cell = tableView.dequeueReusableCell(withIdentifier: "faceSerumTableViewCell", for: indexPath) as! faceSerumTableViewCell
            
            cell.arrowAction = { [weak self] in
                guard let self = self else { return }
                
                let nextVC = haircareViewController()
                self.navigationController?.pushViewController(nextVC, animated: true)
            }
            
            cell.configure(data: viewModel.faceserum)
            return cell
        }
        else if indexPath.row == 4{
            let cell = tableView.dequeueReusableCell(withIdentifier: "superSaverTableViewCell", for: indexPath) as! superSaverTableViewCell
            
            cell.arrowAction = { [weak self] in
                guard let self = self else { return }
                
                let nextVC = haircareViewController()
                self.navigationController?.pushViewController(nextVC, animated: true)
            }
            
            cell.configure(data: viewModel.supersaver)
            return cell
        }
        else if indexPath.row == 5{
            let cell = tableView.dequeueReusableCell(withIdentifier: "CuratorChoiceTableViewCell", for: indexPath) as! CuratorChoiceTableViewCell
            cell.configure(data: CuratorProduct)
            return cell
        }
        else if indexPath.row == 6{
            let cell = tableView.dequeueReusableCell(withIdentifier: "BlogTableViewCell", for: indexPath) as! BlogTableViewCell
            cell.configure(data: BlogImage)
            return cell
        }
        else if indexPath.row == 7{
            let cell = tableView.dequeueReusableCell(withIdentifier: "DeliveryTableViewCell", for: indexPath) as! DeliveryTableViewCell
            cell.configure(data: DeliveryItemImage)
            return cell
        }
        else if indexPath.row == 8{
            let cell = tableView.dequeueReusableCell(withIdentifier: "FollowUsTableViewCell", for: indexPath) as! FollowUsTableViewCell
            return cell
        }
        
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if indexPath.row == 0{
            return 150
        }
        else if indexPath.row == 1{
            return 350
        }
        else if indexPath.row == 2{
            return 350
        }
        else if indexPath.row == 3{
            return 350
        }
        else if indexPath.row == 4{
            return 350
        }
        else if indexPath.row == 5{
            return 350
        }
        else if indexPath.row == 6{
            return 350
        }
        else if indexPath.row == 7{
            return 200
        }
        else if indexPath.row == 8{
            return 100
        }
        return 400
    }
    
}


