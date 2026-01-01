//
//  ProductListModel.swift
//  AssignmentApp
//
//  Created by hitesh ahir on 30/12/25.
//

import UIKit

struct Product {
    var id: Int
    var title: String
    var price: String
    var image: String
    var rating: String
    var brand: String
    var stock: String
    var description: String
    var specs: String
    var category: String
}
extension ProductDTO {
    func toProductVM() -> Product {
        let currencyCode = Locale.current.currency?.identifier
        let priceText =  "\((currencyCode ?? "USD")!) \(self.price)"
        var stockText = "In stock: \(self.stock)"
        if self.stock < 10 {
            stockText = "Only \(self.stock) left"
        }else if self.stock == 0 {
            stockText = "Out of stock"
        }
        var title = self.title
        var specsText: String = ""
           
        for key in specs.keys {
            specsText += (specsText.isEmpty ? "" : "\n") + "\(key) : \(specs[key]?.stringValue ?? "")"
        }
        
      
        
        return Product(id: self.id, title: title, price: priceText, image: self.image, rating: "\(self.rating.rate) ⭐ | \(self.rating.count)",brand: self.brand,stock: stockText,description: self.description,specs: specsText,category: self.category)
    }
}
