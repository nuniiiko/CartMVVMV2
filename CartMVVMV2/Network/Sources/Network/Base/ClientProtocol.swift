//
//  File.swift
//  Network
//
//  Created by Nurefşan gökçen Tuysuz on 10.07.2026.
//

import Foundation
public protocol ClientProtocol{
    func send < T : Decodable > (request : Request) async throws -> T
    // zaman alır + hata verebilir + geriye T tipinde model döner
    //bir istek alır
}
//do {
//    try await send()
//} catch let error as NetworkError {
//    print
//}
//
//try? await send()
