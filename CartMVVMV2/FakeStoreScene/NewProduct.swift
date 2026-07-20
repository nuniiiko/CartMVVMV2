//
//  NewProduct.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 14.07.2026.
//

import Foundation
//Gönderilecek body (Encodable) post decodable değil çünkü bu sefer biz gönderiyotuz 
struct NewProduct: Encodable {
    let title: String
    let price: Double
    let description: String
    let image: String
    let category: String
}
