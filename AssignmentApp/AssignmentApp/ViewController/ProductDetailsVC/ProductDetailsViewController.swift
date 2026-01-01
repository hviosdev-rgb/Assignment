//
//  ProductDetailsViewController.swift
//  AssignmentApp
//
//  Created by hitesh ahir on 31/12/25.
//

import UIKit
import SDWebImage

class ProductDetailsViewController: UIViewController {

    @IBOutlet weak var IMGView: UIImageView!
    @IBOutlet weak var ratingLB: UILabel!
    @IBOutlet weak var titleLB: UILabel!
    @IBOutlet weak var detailsLB: UILabel!
    @IBOutlet weak var priceLB: UILabel!
    @IBOutlet weak var categoryLB: UILabel!
    @IBOutlet weak var specsLB: UILabel!
    @IBOutlet weak var stockLB: UILabel!
    
    var model : ProductDetailsViewModel?
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupView()
        // Do any additional setup after loading the view.
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
    func setupView() {
        
        titleLB.font = UIFont.boldSystemFont(ofSize: 20)
        detailsLB.font = UIFont.systemFont(ofSize: 16)
        detailsLB.textColor = .gray
        priceLB.font = UIFont.boldSystemFont(ofSize: 18)
        ratingLB.font = UIFont.boldSystemFont(ofSize: 14)
        ratingLB.layer.cornerRadius = 4
        ratingLB.clipsToBounds = true
        categoryLB.font = UIFont.systemFont(ofSize: 16)
        specsLB.font = UIFont.systemFont(ofSize: 18)
        stockLB.font = UIFont.systemFont(ofSize: 16)
        
        IMGView.layer.cornerRadius = 12
        IMGView.clipsToBounds = true
        
        
        
        titleLB.text = model?.title
        detailsLB.text = model?.description
        ratingLB.text = model?.rating
        priceLB.text = model?.price
        categoryLB.text = model?.category
        specsLB.attributedText = NSAttributedString(model?.specs ?? "")
        stockLB.text    = model?.stock
        
        if let url = URL(string: model?.img ?? "") {
            IMGView.sd_setImage(with: url, placeholderImage: UIImage(named: "istockphoto"))
        }else {
            IMGView.image = UIImage(named: "istockphoto")
        }
    }

    @IBAction func BackButActions(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
}
