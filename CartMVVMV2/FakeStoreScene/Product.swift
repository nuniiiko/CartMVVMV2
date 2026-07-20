//
//  Product.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 14.07.2026.
//decodable : JSON → Swift çevirisi için. Client, gelen veriyi bu kalıba döker. Bu olmadan decode edemez.

import Foundation


struct Product: Decodable, Identifiable {
    //fakestore'dan gelecek JSON'un Swift'teki kalıbı
    //SwiftUI listesi her satırı ayırt edebilsin
    let id: Int
    let title: String
    let price: Double
    let category: String
    let image: String
}
