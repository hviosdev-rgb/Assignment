//
//  ProductRepositoryImpl.swift
//  AssignmentApp
//
//  Created by hitesh ahir on 30/12/25.
//

import Foundation

protocol ProductRepository {
    func fetchProducts(page: Int,completion: @escaping (Result<ProductListResponse, Error>) -> Void)
}
class FetchProductsUseCase {
    private let repository: ProductRepository

    init(repository: ProductRepository) {
        self.repository = repository
    }

    func execute(page: Int,completion: @escaping (Result<ProductListResponse, Error>) -> Void) {
        repository.fetchProducts(page: page,completion: completion)
    }
}
class ProductRepositoryImpl: ProductRepository {

    private let apiService = APIService()

    func fetchProducts(page: Int,completion: @escaping (Result<ProductListResponse, Error>) -> Void) {
        let url = URL(string: "https://fakeapi.net/products?page=\(page)&limit=10&category=electronics")!

        apiService.request(url: url) { (result: Result<ProductListResponse, Error>) in
            switch result {
            case .success(let dto):
                completion(.success(dto))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
