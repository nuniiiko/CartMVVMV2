//swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription //package library target kullanacağımız için olmalı
                         //pakcage tarifi için gerekli

let package = Package(  //paketin kimliği adı
    name: "Network",
    platforms: [.iOS(.v26)],
    products: [         // bu paket dışarıya neler sunuyor
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library( //dışarıya açılan kapı import edilecek şey
            name: "Network",
            targets: ["Network"] //bu kütüphane network targetından yapılıyor
                                //Product'ın hangi target'tan yapıldığı
        ),
    ],
    targets: [  //paket içindeki gerçek kod modülleri
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(            //asıl source kod modülü
            name: "Network" //Network adında bir target. Bu, asıl kodun yaşadığı yer
        ),

    ],
    swiftLanguageModes: [.v6]  //Hangi Swift dil kurallarıyla çalışacağı
)

