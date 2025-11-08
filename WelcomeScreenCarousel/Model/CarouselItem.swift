//
//  CarouselItem.swift
//  WelcomeScreenCarousel
//
//  Created by Manish Nainwal on 07/11/25.
//
import SwiftUI
// MARK: - Model
struct CarouselItem: Identifiable {
    let id = UUID()
    let imageName: String
    let title: String
}
