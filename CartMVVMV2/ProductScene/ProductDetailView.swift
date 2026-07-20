//
//  ProductDetailView.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 28.06.2026.
//

import SwiftUI

struct ProductDetailView<ViewModel: ProductDetailViewModelInterface>: View {
    //bu nesnenin yaşam döngüsü artık bu view yönetiyor
    //generic olarak ProductDetailViewModelinterface  kullanılıyor
    //hiiç bir yerde cartitem a dokunmuyoruz
    

    @StateObject var viewModel: ViewModel
    //bu view ın structı yeniden yaratılsa bile ilk oluşan haliyle 1 kere yarat ve sakla
    // burayı ilk init ile yaptım hata verdi!!!!
    //var viewmodel:viewmodel
    // init (viewmodel:viewmodel)
    //self.viewmodel = viewmodel
    
    

    var body: some View { // ekran görünüşü

        VStack(spacing: 20) { // alt alta her eleman içinde 20 point boşluk bıraktım

            Image(viewModel.imageName) // burdaki item navigationlinkten gelen item
                .resizable()
                .scaledToFit() //oranı bozmadan değiştir
                .frame(width: 220, height: 220) // en fazla bu kadar alanı kullan

            Text(viewModel.productName)  // navigationlinkten gelen isim
                .font(.title)      // yazı büyüyor
                .bold()           // yazı bold olsun

            Text(viewModel.getPrice())
                .font(.title2)
                .foregroundStyle(.blue) // yazı mavi yaptımm

            Text(viewModel.ProductDescription) // ürün açıklaması geliyor navigationlinkten
                .padding()                // iç boşlukları ayarlar

            Spacer()                      // en altta boşlukları doldursun istedim
        }
        .navigationTitle("Ürün Detayı")
        .navigationBarTitleDisplayMode(.inline) //standart iphone başlığı
    }
}

