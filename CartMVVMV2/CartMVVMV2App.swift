//
//  CartMVVMV2App.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 25.06.2026.
//

import SwiftUI

@main
struct CartMVVMV2App: App {
    var body: some Scene { // tek pencereli bir senaryo bir view değil bir pencereyi temsil ediyor
        WindowGroup {
           
                let router = CartRouter()//compositionroot burda
            //her şeyin nereden geldiğini burası biliyor router burada doğrudan yaratılıyor
                let viewModel = CartViewModel(router: router)
                CartView(viewModel: viewModel)
            //router viewmodele dı ile veriliyor
            //viewmodelde view a dı ile veriliyor
            //ROUTER -> VİEWMODEL -> VİEW 
            }
        }
    }

