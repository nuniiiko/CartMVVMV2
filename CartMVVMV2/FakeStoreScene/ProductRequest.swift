//
//  ProductRequest.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 14.07.2026.
//

import Foundation
import Network

struct ProductRequest: Request {
    var endpoint: any EndpointProtocol { ProductEndpoint() }
}
//get isteği
//hangi adrese nasıl get isteği gidecek
//buildURLRequest()'i hazır alır. Ayrıca method default .GET olur.
