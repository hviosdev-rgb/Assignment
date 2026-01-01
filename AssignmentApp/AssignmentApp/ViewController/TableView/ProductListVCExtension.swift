//
//  ProductListVCExtension.swift
//  AssignmentApp
//
//  Created by hitesh ahir on 30/12/25.
//

import UIKit

extension ProductListViewController : UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel?.products.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell") as! ProductCell
        if let model = viewModel?.products[indexPath.row] {
            cell.setupData(model)
        }
        cell.viewTopCon.constant = (indexPath.row == 0) ? 16 : 8
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if indexPath.row == (viewModel?.products.count ?? 0) - 1 {
            viewModel?.fetchProducts()
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let model = viewModel?.products[indexPath.row] {
            let vc = self.storyboard?.instantiateViewController(identifier: "ProductDetailsViewController") as! ProductDetailsViewController
            vc.model = ProductDetailsViewModel(products: model)
            self.navigationController?.pushViewController(vc, animated: true)
        }
       
    }
    
}
