//
//  CartViewModel.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 25.06.2026.
//
//viewmodel ne yapar ?
// veriyi tutacak, veriyi yönetecek,wiev a veri sağlayacak boss


import Foundation

import Combine
protocol CartViewModelInterface:BaseViewModelProtocol{ //baseviewmodelprotocolden miras alıyor yani observableobjectte geliyor
    //bu view ın görmesine izin verdiğimiz sınır 
    var cartItems : [CartItem] {get} //view burayı sadece okuyabilir değiştiremez
    func numberOfItems() -> Int
    func getItem() ->[CartItem]
    //cart view bunları bilmeli, soyut bir sınıfa bağlı
}

 final class CartViewModel: BaseViewModel<CartRouter>, CartViewModelInterface {
     // generic olarak cartrouter aldı ya push falan baseviewmodelden hazır geldi
     //generic parametre olarak cartrouter ı verdim ayrıca yukardaki interface de uyacak
     //generic davranışı routerdan alacak
     //interface e uyarak view a sunacağı sözleşmeyi ayarliyor
    @Published var cartItems: [CartItem] = [
        
        
    CartItem(
        imageName: "duckMousepad",
        productName: "Ördek Mousepad",
        price: 199.90,
        productDescription: "Yumuşak kumaş yüzeyi ve kaymaz kauçuk tabanı sayesinde konforlu kullanım sunan, sevimli ördek desenli mousepad."
    ),
    CartItem(
        imageName: "miniFoosball",
        productName: "mini Foosball",
        price: 560.00,
        productDescription: "Kompakt tasarımı sayesinde masa üzerinde keyifli vakit geçirmenizi sağlayan, iki kişilik eğlenceli mini langırt oyunu."
    ),
    CartItem(
        imageName: "biodermaCream",
        productName: "Bioderma Sebium Hydra",
        price: 1123.00,
        productDescription: "Akne tedavisi gören ve kuruyan ciltler için geliştirilen, yoğun nemlendirme sağlayan bakım kremi."
    ),
    CartItem(
        imageName: "catMousepad",
        productName: "Kedi Mousepad",
        price: 199.90,
        productDescription: "Sevimli kedi tasarımı, yumuşak yüzeyi ve kaymaz tabanıyla hem şık hem de rahat bir kullanım sunar."
    ),
    CartItem(
        imageName: "rabbitMouse",
        productName: "Kablosuz Tavşan Mouse",
        price: 419.00,
        productDescription: "Ergonomik tasarımı ve kablosuz bağlantısı sayesinde günlük kullanım için konforlu ve pratik bir bilgisayar faresi."
    ),
    CartItem(
        imageName: "kikoLipGloss",
        productName: "KIKO Lip Gloss",
        price: 969.00,
        productDescription: "Dudaklara parlak görünüm kazandıran, hafif yapılı ve uzun süre kalıcılık sağlayan nemlendirici lip gloss."
    ),
    CartItem(
        imageName: "flowerHat",
        productName: "Çiçekli Şapka",
        price: 799.90,
        productDescription: "Güneşten koruyan geniş kenarlı yapısı ve zarif çiçek detaylarıyla yaz kombinlerini tamamlayan şık şapka."
    ),
]
     
     
    
     
     func numberOfItems() -> Int {
         return cartItems.count
     }
     
     func getItem() ->[CartItem]{
         return cartItems
     }
                                               
                                               
        
        
        

       
    
   // func numberOfItems() -> Int {
        //return cartItems.count      //sepetteki ürün sayısını döndüreceğim, bu sadece bir fonkisyon kaç tane ürün var gösteriyor bir şey değiştirmiyor ondan published kullanmadım.
    }
    
    
//}
