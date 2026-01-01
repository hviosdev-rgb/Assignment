//
//  ProductListViewController.swift
//  AssignmentApp
//
//  Created by hitesh ahir on 30/12/25.
//

import UIKit
import Combine

class ProductListViewController: UIViewController {

    
    @IBOutlet weak var tableView: UITableView!
    
    @Published var viewModel: ProductListViewModel?
    private var cancellables = Set<AnyCancellable>()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        // Do any additional setup after loading the view.
    }
    
    func setupViewModel(){
        let repository = ProductRepositoryImpl()
        let useCase = FetchProductsUseCase(repository: repository)
        viewModel = ProductListViewModel(fetchProductsUseCase: useCase)
        viewModel?.fetchProducts()
    }

    func setupView(){
        tableView.separatorStyle = .none
           tableView.separatorInset = .zero
           tableView.layoutMargins = .zero
           tableView.cellLayoutMarginsFollowReadableWidth = false
           tableView.tableFooterView = UIView()

           if #available(iOS 15.0, *) {
               tableView.sectionHeaderTopPadding = 0
           }
        
        setupViewModel()
        viewModel?.$products
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                if self?.viewModel?.products.isEmpty == true {
                    self?.setNoDataMessage("No Data")
                }else{
                    self?.removeNoDataMessage()
                }
                self?.tableView.reloadData()
            }
            .store(in: &cancellables)
        
        viewModel?.$alertData
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.showAlertView()
            }
            .store(in: &cancellables)
    }
    
    func showAlertView(){
        if (viewModel?.alertData?.title ?? "").isEmpty && (viewModel?.alertData?.message ?? "").isEmpty {
            return
        }
        let alert = UIAlertController(title: viewModel?.alertData?.title ?? "", message: viewModel?.alertData?.message ?? "", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Retry", style: .default, handler: { _ in
            self.viewModel?.fetchProducts()
        }))
        self.present(alert, animated: true)
    }
    
    func setNoDataMessage(_ message: String) {
        let label = UILabel()
        label.text = message
        label.textAlignment = .center
        label.textColor = .lightGray
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.numberOfLines = 0
        
        tableView.backgroundView = label
    }
    
    func removeNoDataMessage() {
        tableView.backgroundView = nil
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
