//
//  File.swift
//  Network
//
//  Created by Nurefşan gökçen Tuysuz on 10.07.2026.
//


import Foundation

public final class Client: ClientProtocol {
    //client clientprotocole uyar protocolün istediği sendi yazmak zorunda

    public init() { }
    //public classın dışardan clinet() diye yaratılabilmesi için
    // yani dışarıdan yaratılabilsin diye var, dolduracak şey yok diye boş
    


    public func send<T: Decodable>(request: Request) async throws -> T {
        //generic aldık aşşağıda decode edeceğiz sadece decodable şeyler jsondan çevrilebilir
        //generic karşılğı t geri dönüyor
        
        //zarf hazırlama gibi
        guard let urlRequest = request.buildURLRequest() else {
            throw NetworkError.badURL
        }
        

        //zarf gitti
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        //urlsession istek atmak için apple ın native aracı dışardan bir kütüphaneye ihityacımız olmuyor bu sayede
        // try await hem zaman alır hem patlayabilir anlamına geliyor
        // tuple kullandık data, response ikisinin aynı anda dönmesini istiyoruz
        // data : asıl veri , response : durum kodu

        
        //hata var mı diye kontrol ediliyor
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.invalidResponse
            //response  tipi genel urlresponse bize durum kodu lazım buda httpurlresponseda var onun için genel -> özel ki durum kodunu okuyabileleim
        }

        
        //json modele dönüşüyor
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingError
            //sunucu veriyi json metni olarak gönderir swift bunu anlayamaz jsondecoder bunu yapar .
            //bu fonksiyondan çıkan her hatanın networkerror tipinde olmasını istiyoruz
            //jsondecoder hatasını decodererror a dönüştürüyoruz 
        }
    }
}
