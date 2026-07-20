//
//  BaseViewModel.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 30.06.2026.
//tüm viewların miras alacağı generic  base

import Foundation
import Combine
import UIKit

protocol BaseViewModelProtocol:ObservableObject{
    //Bu nesne değişince SwiftUI ekranı otomatik yenilesin
    func setViewController(_ viewController: UIViewController)
}


class BaseViewModel<R: RouterProtocol>: BaseViewModelProtocol {
    //bu sınıf bir R ile çalışacak ve bu R type kesinlikle RouterProtocle uymalı ve baseviewprotocole de uyması lazım ki ileride publish ile diğer classlarda tanımlansın
    func setViewController(_ viewController: UIViewController) {
        router.viewController = viewController
        //Görevi: router'a "şu an hangi ekrandayızı set ediyorum
    }
    let router : R // R değişmeyeceği için let tanımladım
    //strong bir referans router silinmemeli
    //let router = cartrouter () olsaydı generic kullanmamın hiç bir anlamı olmazdı sıkı sıkıya bağlı olurdu (tightly coupled)
     init (router : R) { // dependency injection kendi routerını yaratmıyor dışardan parametre olarak alıyor . viewmodel routerın nasıl oluştuğunu bilmiyor bu sayede
        self .router = router
    }
}
