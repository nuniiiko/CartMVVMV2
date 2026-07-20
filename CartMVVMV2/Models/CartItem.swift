//
//  CartItem.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 25.06.2026.
//


import Foundation     //uuıd bu kütüphane içinde 

struct CartItem: Identifiable {

    let id = UUID() //her ürüne farklı kimlik verecek identifiable sayesinde

    let imageName: String  //  assets dosyası içindeki resimlerin adını  string ile oluşturdum
    let productName: String //ürün adı
    let price: Double       //ürün fiyatı double döndürdüm küsuratlı fiyatlar için
    let productDescription: String //ürün açıklamaları
}
