//
//  ProductListViewModel.swift
//  AssignmentApp
//
//  Created by hitesh ahir on 30/12/25.
//

import Foundation
import Combine

class ProductListViewModel {
    @Published var products: [Product] = []
    @Published var alertData: AlertDataModel?
    var page: Int = 0
    let fetchProductsUseCase: FetchProductsUseCase
    init(fetchProductsUseCase: FetchProductsUseCase) {
        self.fetchProductsUseCase = fetchProductsUseCase
    }
    
    func fetchProducts() {
        if self.page == -1 {
            return
        }
        fetchProductsUseCase.execute(page: page, completion: {
            [weak self] result in
                switch result{
                case .success(let productsRepDTO):
                    let data = productsRepDTO.data.map { $0.toProductVM()}
                    if data.count == 0 || productsRepDTO.pagination.total == self?.products.count ?? 0   {
                        self?.page = -1
                        return
                    }
                    self?.page += 1
                    self?.products.append(contentsOf: data)
                case .failure( let error):
                    self?.alertData = AlertDataModel(title: "Error", message: error.localizedDescription)
                    break
                }
        })
    }
    
    
}

