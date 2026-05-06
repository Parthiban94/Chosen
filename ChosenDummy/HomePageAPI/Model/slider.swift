import Foundation
import SwiftyJSON

struct Slider{
    
    let imageUrl: String
    let title: String
    
    init(json: JSON) {
        
        self.title = json["title"].stringValue
        self.imageUrl = json["image_url"].stringValue
        
    }
    
}

struct Product{
    let imageUrl: String
    let title: String
    let type:  String
    
    init(json: JSON) {
        
        self.title = json["title"].stringValue
        self.imageUrl = json["image_url"].stringValue
        self.type = json["type"].stringValue
    }
}

struct HairCare{
    let imageUrl: String
    let title: String
    let price: String
    
    init(json: JSON)
    {
        self.title = json["title"].stringValue
        self.imageUrl = json["image_url"].stringValue
        self.price = json["price"].stringValue
    }
}

struct FaceSerum{
    let imageUrl: String
    let title: String
    let price: String
    
    init(json: JSON)
    {
        self.title = json["title"].stringValue
        self.imageUrl = json["image_url"].stringValue
        self.price = json["price"].stringValue
    }
}

struct SuperSaver{
    
    let imageUrl: String
    let title: String
    let price: String
    
    init(json: JSON)
    {
        self.title = json["title"].stringValue
        self.imageUrl = json["image_url"].stringValue
        self.price = json["price"].stringValue
    }
}

struct CuratorChoice{
    
    let curatorImages: String
    let curatorLabel: String
    
}

struct Blog{
    
    let blogImages: String
}

struct DeliverySection{
    let sectionAnimatiion: String
    let sectionTitle: String
}

struct HomeSliderResponse {
    
    var status: Bool
    let sliders: [Slider]
    let products: [Product]
    let haircare: [HairCare]
    let faceserum: [FaceSerum]
    let supersaver: [SuperSaver]
    
    init(json: JSON) {
        
        self.status = json["status"].boolValue
        
        let sliderArray = json["sliders"].arrayValue
        
        // All sliders
        self.sliders = sliderArray.map {
            Slider(json: $0)
        }
        
        self.products = sliderArray.map {
            Product(json: $0)
        }
        
        self.haircare = sliderArray.map{
            HairCare(json: $0)
        }
        
        self.faceserum = sliderArray.map{
            FaceSerum(json: $0)
        }
        
        self.supersaver = sliderArray.map{
            SuperSaver(json: $0)
        }
        
        print("Sliders:", sliders.count)
        print("Products:", products.count)
        print("Haircare:", haircare.count)
        print("FaceSerum:", faceserum.count)
    }
}

/*struct HomeSliderResponse{
    
    var status: Bool
    let sliders: [Slider]
    let products:[Product]
    
    init(json: JSON) {
        
        self.status = json["status"].boolValue

        //let data = json["data"]
        self.sliders = json["sliders"].arrayValue.map{
            Slider(json: $0)
        }
        
        self.products = json["products"].arrayValue.map{
            Product(json: $0)
        }
        
//        for item in json["sliders"].arrayValue {
//            let slider = Slider(json: item)
//            sliderArray.append(slider)
//        }
//        
//        self.sliders = sliderArray
    }
}*/


/*struct HomeSliderResponse{
    
    var status: Bool
    
    var sliders: [Item] = []
    var products: [Item] = []

    init(json: JSON){
        
        self.status = json["status"].boolValue
        self.sliders = json["data"]["sliders"].arrayValue.map { Item(json: $0) }
        self.products = json["data"]["products"].arrayValue.map { Item(json: $0) }
    }
    
}*/


