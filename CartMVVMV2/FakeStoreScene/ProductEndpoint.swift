//
//  ProductEndpoint.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 14.07.2026.
//

import Foundation
import Network

struct ProductEndpoint: EndpointProtocol {
    var domain: Domain { .fakeStore }
    var path: String { "products" }
}
//EndpointProtocol'ün default extension'ı zaten url leri karşılıyor ben sadece farklı olanları yazıyorum yani makineyi hazır alır yazmaz 
