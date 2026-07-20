//
//  BaseViewController.swift
//  CartMVVMV2
//
//  Created by Nurefşan gökçen Tuysuz on 1.07.2026.
//
import UIKit
import SwiftUI

import Foundation
class BaseViewController<Content: View, ViewModel: BaseViewModelProtocol>: UIHostingController<Content> {
     
    //content adında bir yer tutucum var hangi somut tip gelirse gelsin view protocolüne uyacak . bu sayede controller hangi swiftuı viewını saracak bilecek
    // baseviewmodelprotocol une uyan viewmodeller gelecek
    //bir swiftuı view ı uıviewcontroller olarak göstermek için
    // contenti hosting generiğine veriyorum
    //hangi view ı saracağını contente veriyorum
    
    // MARK -  stored properties
    let contentView: Content // VC nin saracağı swiftuı view
    let viewModel: ViewModel // Vievmodel referansı
    // MARK: - <#Section#>
    init(contentView: Content, viewModel: ViewModel) {
        self.contentView = contentView
        self.viewModel = viewModel
        
        super.init(rootView: contentView)
    }
    
    //dışardan contentview ve viewmodel istediğim için (generic)
    //ve dışardan gelen parametreleri kendi propertylerimize veriyoruz
    // uıhostingcontroller kurucusu root a swiftuı view ı veriyoruz
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
        //Storyboard'dan yüklenirse çağrılır ama sen storyboard kullanmıyorum
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        viewModel.setViewController(self)
        //bu şu anki ekran bunu viewmodele veriyor viewmodelde router a veriyor 
    }
}

