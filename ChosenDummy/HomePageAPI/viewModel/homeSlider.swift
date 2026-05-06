//import Foundation
//import SwiftyJSON
//
//class HomeViewModel{
//    
//    var sliders: [Slider] = []
//        
//    var reloadData: (() -> Void)?
//    
//    
//    func fetchSliders(){
//        
//        guard let url = URL(string: "https://app.chosenstore.in/api/gethomesliders") else {
//            return
//        }
//        
//        //var request = URLRequest(url: url)
//        //request.httpMethod = "POST"
//        
//        URLSession.shared.dataTask(with: url) { data, _, _ in
//            
////            if let error = error {
////                print("API Error:", error.localizedDescription)
////                return
////            }
//            
//            guard let data = data else { return }
//            
//            
//                        do {
//            
//                            let json = try JSON(data: data)
//                            let responseModel = HomeSliderResponse(json: json)
//                            print("Status:", responseModel.status)
//            
//                            self.sliders = responseModel.sliders
//            
//                            for slider in self.sliders {
//                                print("Title:", slider.title)
//                                print("image URL", slider.imageUrl)
//                            }
//                        }catch{
//                            print("JSON Error:", error.localizedDescription)
//                        }
//                    }.resume()
//            
//    }
//    
//}
//
//
//
//
//
//
/*import Foundation
import SwiftyJSON

class HomeViewModel {
    
    var sliders: [Slider] = []
    var reloadData: (() -> Void)?
    
    func fetchSliders() {
        
        guard let url = URL(string: "https://app.chosenstore.in/api/gethomesliders") else {
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                print("API Error:", error.localizedDescription)
                return
            }
            
            if let data = data {
                
                do {
                    let jsonObject = try JSONSerialization.jsonObject(with: data, options: [])
                    
                    let prettyData = try JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted)
                    
                    if let prettyString = String(data: prettyData, encoding: .utf8) {
                        print("RAW JSON 👇\n\(prettyString)")
                    }
                    
                } catch {
                    print("Pretty Print Error:", error.localizedDescription)
                }
            }
            
            // ✅ Correct parsing
            let json = JSON(data)
            let responseModel = HomeSliderResponse(json: json)
            
            print("Status:", responseModel.status)
            print("Slider Count:", responseModel.sliders.count)
            
            self.sliders = responseModel.sliders
            
            print("self - sliders conunt:", self.sliders.count)
            DispatchQueue.main.async {
                self.reloadData?()
            }
            
        }.resume()
    }
}*/

import Foundation
import SwiftyJSON

class HomeViewModel {
    
    var sliders: [Slider] = []
    var products: [Product] = []
    var haircare: [HairCare] = []
    var faceserum: [FaceSerum] = []
    var supersaver: [SuperSaver] = []
    var reloadData: (() -> Void)?
    
    
    func fetchSliders() {
        
        guard let url = URL(string: "https://app.chosenstore.in/api/gethomesliders") else {
            return
        }
            
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            
            if let error = error {
                print("API Error:", error.localizedDescription)
                return
            }
            
            guard let data = data else { return }
            
            let json = JSON(data)
            //print("🔥 FULL JSON:", json)
            let responseModel = HomeSliderResponse(json: json)
            
            print("Status:", responseModel.status)
            print("Slider Count:", responseModel.sliders.count)
            print("Product Count:", responseModel.products.count)
            print("haircare Count:", responseModel.haircare.count)
            print("facrScrum Count:",responseModel.faceserum.count)

            print("Title: ", )
            
            self.sliders = responseModel.sliders
            self.products = responseModel.products
            self.haircare = responseModel.haircare
            self.faceserum = responseModel.faceserum
            self.supersaver = responseModel.supersaver
            
            DispatchQueue.main.async {
                self.reloadData?()
            }
            
        }.resume()
    }
}
