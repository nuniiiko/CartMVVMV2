//
//  ProductDetailRouter.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 30.06.2026.
//
import UIKit
import Foundation
// RouterProtocelden miras alıyor dolaylı olarak uymaları gerekli
protocol ProductDetailRouterProtocol : RouterProtocol{
    func pushProductDetail(item: CartItem)
}

extension ProductDetailRouterProtocol {
    func pushProductDetail(item: CartItem) {
    let viewController = ProductDetailRouter.createModule(item: item)
        //detay ekranını kurup push ile ileri gidiyor 
        push(to: viewController)
    }
}



final class ProductDetailRouter: ProductDetailRouterProtocol {
    var viewController: UIViewController?
    
  
    
    //iki ayrı view için ayrı protocol yaptım her ekranın ihtiyacı ileride farklı olabilir.
    //her viewmodel ihtiyacı olmayan methodları görebilirdi
    
    
    static func createModule(item: CartItem) -> UIViewController {
        
        
        let router = ProductDetailRouter()
        let viewModel = ProductDetailViewModel(item: item ,router : router)
        let contentView = ProductDetailView (viewModel:viewModel )
        let viewController = ProductDetailViewController(contentView: contentView, viewModel:viewModel)
        router.viewController = viewController
        return viewController
    }
}
