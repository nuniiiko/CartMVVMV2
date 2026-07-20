//
//  ProductListViewModel.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 14.07.2026.
//
//client ile çeker + listeyi tutar 
import Foundation
import Network
import Combine

@MainActor // tüm işleri main threadde tutar uı güvenli güncellenir
final class ProductListViewModel: ObservableObject {

    @Published var products: [Product] = []
    @Published var errorMessage: String?

    private let client: ClientProtocol//Protocol injection!!!!!!

    init(client: ClientProtocol = Client()) { //varsayılan gerçek Client; testte MockClient verebiliriz bu sayade .
        self.client = client
    }
    func fetchProducts() async {
        do {  // burda t product oldu istediğimizi verebilir generic burda işe yarıyor boş kutu gibi
            let products: [Product] = try await client.send(request: ProductRequest())
            self.products = products
        } catch {
            self.errorMessage = "Ürünler alınamadı"
            print("Hata:", error)
        }
    }

    func addProduct() async { // gönderilecek body hazırlanıyor
        let newProduct = NewProduct(
            title: "Nuninin Ürünü",
            price: 29.99,
            description: "Benim eklediğim ürün",
            image: "https://i.pravatar.cc/150",
            category: "kitap"
        )

        do {//dönen ürünü post get önemli değil cevabı alır decode eder 
            let created: Product = try await client.send(request: AddProductRequest(newProduct: newProduct))
            print("Eklendi! Sunucudan dönen id:", created.id)
            products.insert(created, at: 0) // dönen ürünü listenin en başına ekle
        } catch {
            errorMessage = "Ürün eklenemedi"
            print("POST Hata:", error)
        }
    }
  }


    

