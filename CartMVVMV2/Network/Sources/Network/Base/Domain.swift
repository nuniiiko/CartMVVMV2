//
//  File.swift
//  Network
//
//  Created by Nurefşan gökçen Tuysuz on 9.07.2026.
//"Hangi sunucuya gideceğiz?" — adreslerin tutulduğu yer.

import Foundation
                    //sınırlı sayıdaki seçeneklerde enum kullan !!
public enum Domain { //ileride Services katmanı (UserEndpoint) bunu görecek
    case `default`   //backtick değişken olan default
    case dummyJson   //gerçek test apisi
    case fakeStore

    var baseURL: String { // her domainin ana adresini verir
        switch self {
        case .default: //Varsayılan için adres henüz belli değil
                       //Değer saklamaz; sorulduğunda anlık üretir
            return ""
        case .dummyJson:
            return "dummyjson.com" //dummyJson için gerçek adresi döndürür.
        case .fakeStore:
            return "fakestoreapi.com"
        }
    }
}
