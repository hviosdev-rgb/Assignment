//
//  APIService.swift
//  AssignmentApp
//
//  Created by hitesh ahir on 30/12/25.
//

import Foundation
import NVActivityIndicatorView
import UIKit

class APIService {
    let nvActivityIndicatorType = NVActivityIndicatorView(frame: CGRect(x: 60 , y: 60, width: 120, height: 80), type: NVActivityIndicatorType.ballPulseSync, color: UIColor.green  , padding: 5)


    func request<T: Decodable>(
        url: URL,
        completion: @escaping (Result<T, Error>) -> Void
    ) {

        DispatchQueue.main.async {
            LoaderManager.shared.show()

        }
        var request = URLRequest(url: url)
        request.cachePolicy = .reloadIgnoringLocalCacheData
        request.timeoutInterval = 15
        
        URLSession.shared.dataTask(with: request) { data, _, error in
            DispatchQueue.main.async {
                LoaderManager.shared.hide()
            }
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else { return }

            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}
