//
//  BaseRouter.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 30.06.2026.
//

import Foundation
import UIKit

protocol RouterProtocol : AnyObject {
    
    //hangi methodların olacağını ya da ortak olacağını bilmiyorum onun için boş .
    //bunun arc ile ilgisi var weak sadece class için çalışır .struct için çalışmaz anyobject kısıtı koyarak bu protocole sadece classlar uyabilir dedik . ileride router ı weak tutmak istersek yapabiliriz
        var viewController: UIViewController? { get set }
        func push(to: UIViewController)
        func present(to: UIViewController)
        func pop()
        func dismiss()
}
extension RouterProtocol{  // 4 method ekledim
    //extension stored property ekleyemez sadece computed property ekleyebilri
    //çünkü zaten protocol soyut bir kavram
    var viewController: UIViewController? {
     get {nil}
     set {}
    }
    func push(to: UIViewController) {}
        func present(to: UIViewController) {}
        func pop() {}
        func dismiss() {}
    //protocolün default davranışları mesela pop kullanmayacak o zaman hata almamak için
    //default implementation!!!!!!
}

class BaseRouter:RouterProtocol {
         
    weak var viewController: UIViewController? = nil//şu an bulunduğum ekran
        //implemmentasyonu yaptım
        //stored property
        func push(to: UIViewController) { //gidilecek ekranı ver diyor
            guard let viewController, let navigationController = viewController.navigationController else { return }
            navigationController.pushViewController(to, animated: true)
        }
        
        func present(to: UIViewController) { //açacağın ekranı ver
            guard let viewController else { return } //şu anki ekranı alıyor
                                                     //nil mi kontrol ediyor gerçek ekranım var mı kontrolü
            let navigationController = UINavigationController(rootViewController: to)
            viewController.present(navigationController, animated: true)
            
        }
        
        func pop() {
            viewController?.navigationController?.popViewController(animated: true)
        }
        
        func dismiss() {
            viewController?.dismiss(animated: true)
        }
    
}

