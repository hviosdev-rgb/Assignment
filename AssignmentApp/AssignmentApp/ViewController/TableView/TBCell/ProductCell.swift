//
//  ProductCell.swift
//  AssignmentApp
//
//  Created by hitesh ahir on 30/12/25.
//

import Foundation
import UIKit
import SDWebImage

class ProductCell: UITableViewCell {
    @IBOutlet weak var bgView: UIView!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var titleLB: UILabel!
    @IBOutlet weak var priceLB: UILabel!
    @IBOutlet weak var descriptionLB: UILabel!
    @IBOutlet weak var categoryLB: UILabel!
    @IBOutlet weak var detailLBHeightCon: NSLayoutConstraint!
    @IBOutlet weak var viewTopCon: NSLayoutConstraint!
    
    
    func setupData(_ model:Product){
        
        titleLB.font = UIFont.boldSystemFont(ofSize: 18)
        priceLB.font = UIFont.boldSystemFont(ofSize: 16)
        categoryLB.font = UIFont.systemFont(ofSize: 16)
        descriptionLB.font = UIFont.systemFont(ofSize: 14)
        descriptionLB.textColor = .gray
        imgView.layer.cornerRadius = 8
        
        bgView.layer.cornerRadius = 12
        bgView.layer.masksToBounds = false

        bgView.layer.shadowColor = UIColor.black.cgColor
        bgView.layer.shadowOpacity = 0.08
        bgView.layer.shadowOffset = CGSize(width: 0, height: 3)
        bgView.layer.shadowRadius = 6
        
        titleLB.text = model.title
        priceLB.text = model.price
        descriptionLB.text = model.description
        categoryLB.text = model.category
        if let url = URL(string: model.image) {
            imgView.sd_setImage(with: url, placeholderImage: UIImage(named: "istockphoto"))
        }else {
            imgView.image = UIImage(named: "istockphoto")
        }
        
        DispatchQueue.main.async{
            self.detailLBHeightCon.constant =  self.heightForText(model.description, font:  self.descriptionLB.font!, width: self.descriptionLB.frame.width)
        }
    }
    
    func heightForText(_ text: String,
                       font: UIFont,
                       width: CGFloat) -> CGFloat {

        let label = UILabel()
        label.numberOfLines = 0
        label.font = font
        label.text = text

        let size = label.sizeThatFits(CGSize(width: width, height: .greatestFiniteMagnitude))
        return size.height
    }
}
