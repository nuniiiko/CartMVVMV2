//
//  File.swift
//  Network
//
//  Created by Nurefşan gökçen Tuysuz on 9.07.2026.
//

import Foundation
                                  //hatalar sınırlı ve belirli olduğu için enum kullandık
public enum NetworkError: Error { //Swift'in Error protokolüne uyar.
    case badURL //URL kurulamadı
    case invalidResponse  //sunucu beklenmedik cevap verdi
    case requestFailed  // istek atılamadı
    case decodingError  //gelen JSON, modele çevrilemedi
}
