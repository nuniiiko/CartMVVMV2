//
//  File.swift
//  Network
//
//  Created by Nurefşan gökçen Tuysuz on 9.07.2026.
// Bana domain + path ver, sana URL kurayım


import Foundation

public enum EndpointURLComponent {
    public static let urlScheme: String = "https"
    //burada sadece https saklanıyor ondan dolayı enum kullandım
    //projde herkes aynı scheme'i kullanıyor yani
    //static obje oluşturmadan kullanmak için
}

//    https://dummyjson.com/users
//    !! domain / baseURL / path / queryItems { get }  !!



public protocol EndpointProtocol { //kim endpoint olacaksa bana bunları vermek zorunda diyor
    var domain: Domain { get }
    var baseURL: String { get }
    var path: String { get }
    var queryItems: [String: Any?]? { get }
}

//
public extension EndpointProtocol {
    //Her endpoint bunları tek tek yazmak zorunda kalmasın diye
    
    var url: URL { buildURL() }
    var domain: Domain { .default }
    var baseURL: String { domain.baseURL }
    var path: String { "" }
    var queryItems: [String: Any?]? { nil }
    
}

// 
public extension EndpointProtocol {
    //parçaları birleştirip gerçek url oluşturuyor
    func buildURL() -> URL {
        var components = URLComponents() //apple hazır kutu
        components.scheme = EndpointURLComponent.urlScheme
        components.host = baseURL
        components.path = "/" + path

        if let queryItems = queryItems { //eğer query varsa onuda ekliyor
            components.queryItems = queryItems.compactMap { (key, value) in
                guard let value = value else { return nil }
                //eğer url burda oluşmadıysa hata versin 
                return URLQueryItem(name: key, value: "\(value)")
            }
        }

        guard let url = components.url else {
            preconditionFailure("Invalid URL components: \(components)")
        }
        return url
    }
}
