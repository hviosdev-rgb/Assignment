//
//  ProductDetailsViewModel.swift
//  AssignmentApp
//
//  Created by hitesh ahir on 31/12/25.
//

import UIKit

class ProductDetailsViewModel {
    var products: Product
    init(products: Product) {
        self.products = products
    }
    
    var title : String {
        products.brand + "\n" + products.title
    }
    var price : String {
        products.price
    }
    var img : String {
        products.image
    }
    var rating : String {
        " \(products.rating) "
    }
    var description : String {
        products.description
    }
    var category : String {
        products.category
    }
    var stock : String {
        products.stock
    }
    var specs: AttributedString {
        var result = AttributedString("Specs\n")
        result.font = UIFont.systemFont(ofSize: 16, weight: .bold)

        var specsText = AttributedString(products.specs)
        specsText.font = UIFont.systemFont(ofSize: 16)
        specsText.foregroundColor = .gray
        result.append(specsText)
        return result
    }
}
