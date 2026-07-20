//
//  CartRouter.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 30.06.2026.
//
import UIKit
import Foundation // RouterProtocelden miras alıyor dolaylı olarak uymaları gerekli


final class CartRouter: BaseRouter {
    //burda miras alıyor baserouterdan cunku bir class
    //    CARTROUTER ---- BASEROUTER (MİRAS ALIYOR POP PUSH HAZIR DEVRALDI)
    //final class cunku bu sınıflardan başka sınıf türemesin diye
    //neden iki tane ayrı router kullandım ?
    //çünkü SOLİD prensibinin I : Interface Segregation
    //mesela productdetailview  meethodları cartview a ait methodları görürdü !!!!!!!!!!!!!!!!!!!
    //type safety sağlar
    
    
    
    
    
    
    static func createModule() -> UIViewController {
        
        let router = CartRouter() // boş cartrouter nesnesi
        let viewModel = CartViewModel( router: router)
        // router viewmodele verildi . INJECTION
        let contentView = CartView(viewModel:viewModel)
        let viewController = CartViewController(contentView: contentView,viewModel: viewModel)
        
        return viewController
    }
    
}
