//
//  WelcomeScreenCarouselApp.swift
//  WelcomeScreenCarousel
//
//  Created by Manish Nainwal on 07/11/25.
//

import SwiftUI

@main
struct WelcomeScreenCarouselApp: App {
    var body: some Scene {
        WindowGroup {
            CarouselView(items: [
                CarouselItem(imageName: "banner1", title: "Malaysia"),
                CarouselItem(imageName: "banner2", title: "Thailand"),
                CarouselItem(imageName: "banner3", title: "Dubai")
                //we can add as many images and name here it wont take more than a minute or two
            ])
        }
    }
}

extension String: @retroactive Identifiable {
    public var id: String { self }
}
