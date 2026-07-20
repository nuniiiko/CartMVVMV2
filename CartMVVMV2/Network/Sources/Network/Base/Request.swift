//
//  File.swift
//  Network
//
//  Created by Nurefşan gökçen Tuysuz on 9.07.2026.
// computed property ---------   Değer saklamaz, sorulunca üretir
//diyelim ki apiye istek atmak istiyorum ama url yetmiyor get postta lazım
//request hepsini bir arada topluyor
import Foundation


public protocol Request {
    var endpoint:  EndpointProtocol { get } //swift 6 da bir protocol tip olarak kullanılırsa any konulur başına
    var method: HTTPMethod { get } // get post hangisi kullanılacak
    var header: [String: String] { get } //anahtar değer, dictionary
    var body: ( Encodable)? { get } //json a dönüştürme
}


public extension Request {
    var method: HTTPMethod { .GET } //method belirtilmezse otomatik get olsun
    var header: [String: String] { [:] } //header yoksa boş gönder
    var body: ( Encodable)? { nil } //body yoksa nil gitsin
}

//elimizdeki tüm bilgileri kullanarak urlrequest oluşturuyoruz
public extension Request {
    func buildURLRequest() -> URLRequest? {
        var urlRequest = URLRequest(url: endpoint.url)
        urlRequest.allHTTPHeaderFields = header
        //Hazırladığım Header sözlüğünü URLRequest'in Header alanına yerleştir.
        urlRequest.httpMethod = method.rawValue
        if let body {
            urlRequest.httpBody = try? JSONEncoder().encode(body)
            //elimizde body varsa bunu httpbody e koyuyor 
        }
        return urlRequest
    }
}
