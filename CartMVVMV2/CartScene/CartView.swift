//
//  CartView.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 25.06.2026.
//
import SwiftUI

struct CartView<ViewModel: CartViewModelInterface>: View {
    // bu view CartViewModelInterface buna uyan bir tip ile çalışabilir .
    // eğer stateobject var viewmodel : carviewmodel ile yaparsam somut bir sınıfa sıkı sıkıya bağlı olur


    @StateObject var viewModel: ViewModel
    //Bu viewModel'i bir kere yarat ve sakla. Ekran (struct) yeniden çizilse bile viewModel'i sıfırdan yaratma, aynısını koru." SwiftUI struct'ları çok sık yeniden yaratır; @StateObject viewModel'in ömrünü korur
    
    var body: some View {
        
        NavigationStack {
            
            List {
                
                //gezilen dizinin elemanı viewmodel değil doğrudan . burada doğrudan ham veri hiç bir dönüşüm olmadan ekrana basıyorum .
                ForEach(viewModel.cartItems) { item in  //cartitem arrayini tek tek list içine yazmak istemedim viewmodeli kullanmamış gibi olurdum ondan dolayı foreach kullanıp tek tek geziyorum array içini
                    NavigationLink {

                        ProductDetailView(
                            viewModel: ProductDetailViewModel(
                                item: item,
                                router: ProductDetailRouter()
                               //cartview pdviewı inşa ederken ona zaten viewmodel + router gerekli olanları inşa edip veriyor 
                            )
                        )

                        } label: {

                    
                            HStack { //yatay yerleştirme fotoğraf ve ürün bilgisi yan yana yatay yerleştirme
                                
                                
                                Image(item.imageName) //string olarak verdiğim rsimleri getirir
                                    .resizable()      //resim boyutu değiştirir
                                    .scaledToFit()    //oranı bozmadan resmi çerçeveye sığdırır
                                    .frame(width: 60, height: 60)// 40.40 kare olsun resimler
                                
                                VStack(alignment: .leading) {   //ürün adı ve fiyatını sola hizzalar // dikey yerleştirme mesela ürün ad fiyat alt alta
                                    
                                    Text(item.productName)     //ürün adı gösterecek foreach her dolaştığı iterasyondaki item yazacak sırayla
                                        .font(.headline)       //buda font değiştirme
                                    
                                    Text("\(item.price, specifier: "%.2f") TL") //ürün fiyatını ondalıklı olarak göstercek
                                        .font(.subheadline) //font ayarları
                                        .foregroundStyle(.gray)
                                    
                                }
                            }
                        .navigationTitle("NUNİNİN SEPETİ")
                        
                        Spacer()//bunu hiç bilmiyordum daha düzenli olsun diyeymiş yazıları sola iter ve boşlukları doldururmuş
                    }
                }
            }
        }
    }
}
                                                        
    

