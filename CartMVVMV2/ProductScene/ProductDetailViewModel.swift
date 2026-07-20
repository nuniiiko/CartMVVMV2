//
//  File.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 29.06.2026.
//

import Foundation
import Combine

protocol ProductDetailViewModelInterface : BaseViewModelProtocol { //view artık tüm caritem ı  almayacak bu 4 parametreyi alacak
    //sadece viewmodel türetilmiş değerleri görüyor viewmodeli değil
    var imageName:String{get}
    var productName:String{get}
    var ProductDescription:String{get}
    func getPrice() -> String
}
final class ProductDetailViewModel: BaseViewModel<ProductDetailRouter>, ProductDetailViewModelInterface {
    
    //generic olarak routerdan alıyor methodları
    //interface e uyarak view a sunacağı sözleşme
    
    private let item: CartItem //viewmodelin çalışacağı veri
                               //private çünkü sadece viewmodel kullanacak
                                //dışarı sunulaccak özellikleri extension ile sağladık burada obje nasıl oluşturuldu onu yaptık yani objeyi oluşturdum
                                 //extension ile özellikleri verdim
    //data sadece burdan erişilebilir view dışardan veriye ulaşamaz !!!!
    // gerçek veri burada saklanıyor onun için view sadece interface üzerinden yukarıda yazdıklarıma erişsin .
    init(item: CartItem, router: ProductDetailRouter) {// yine dışardan alıyor hangi ürünün gösterileceği ve routerı 
        self.item = item
        //alt sınıf stored propertyleerini doldurmadan üst sınıf initi çağırılmaz
        super.init(router: router)// baseviewmodelin initini çağırıp routerı orayada kaydedilmesini sağlıyrouz
    }
}
    
    
    extension ProductDetailViewModel{ //interfacein gerektirdiği propertyler
        //viewmodelin dışarı sunduğu özellikler
        // neden extension neden class değiil ???
        //bu sınıfın temel iskeleti hangi sözleşmeyi karşılıyor belli oluyor .
        
        var imageName: String {
            item.imageName
        }
        var productName: String {
            item.productName
        }
        var ProductDescription: String {
            item.productDescription
        }
        func getPrice() -> String {
            let formatPrice = String(format: "%.2f", item.price)
            return formatPrice
            
            //içeride bir hesaplama var ondan dolayı func 
        }
    }
    
    
    

