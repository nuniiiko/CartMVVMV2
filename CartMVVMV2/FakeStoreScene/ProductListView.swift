//
//  ProductListView.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 14.07.2026.
//
//ekranda gösterir listeyi resimleriyle beraber çeker

import SwiftUI

struct ProductListView: View {
    @StateObject private var viewModel = ProductListViewModel()
//listeyi burda bir kere yarat ve sakla yeniden çizilse bile korur
    
    var body: some View {
        NavigationStack {
            List(viewModel.products) { product in
                HStack(spacing: 12) {
                    AsyncImage(url: URL(string: product.image)) { image in
                        image.resizable().scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 50, height: 50)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(product.title)
                            .font(.subheadline)
                            .lineLimit(2)
                        Text("$\(product.price, specifier: "%.2f")")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Ürünler")
            .task { // ekran görününce veriyi çeker 
                await viewModel.fetchProducts()
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Ekle") {//butonun işi senkron olduğu için async işi task ile başlatıyor .
                        Task {
                            await viewModel.addProduct()
                        }
                        
                    }
                }
            }
        }
    }
}
#Preview {
    ProductListView()
}
