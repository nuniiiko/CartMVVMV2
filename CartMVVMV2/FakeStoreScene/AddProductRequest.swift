//
//  AddProductRequest.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 14.07.2026.
//POST isteği (body + header)

import Foundation
import Network

struct AddProductRequest: Request {
    let newProduct: NewProduct //gönderilecek içeriği dışarıdan alır yani yaratılırken verir

    var endpoint: any EndpointProtocol { ProductEndpoint() }
    var method: HTTPMethod { .POST }//!!! get değil post veri gönderiyoruz
    var header: [String: String] { ["Content-Type": "application/json"] }
    //postta header önemli gönderdiğimiz verinin json olduğunu söylüyoruz
    var body: (any Encodable)? { newProduct } // gette body yoktu ama postta var 
}
