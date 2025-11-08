//
//  CarouselView.swift
//  WelcomeScreenCarousel
//
//  Created by Manish Nainwal on 07/11/25.
//

import SwiftUI


// MARK: - View
struct CarouselView: View {
    @StateObject private var viewModel: CarouselViewModel
    
    //below is the maximum default height of the card frame
    private let maxDefaultHeight: CGFloat = 250

    init(items: [CarouselItem]) {
        _viewModel = StateObject(wrappedValue: CarouselViewModel(items: items))
    }

    var body: some View {
        GeometryReader { outerGeo in
            let availableHeight = outerGeo.size.height
            let tileSide = min(availableHeight, maxDefaultHeight)
            let containerWidth = outerGeo.size.width
            let centerInset = (containerWidth - tileSide) / 2

            VStack(spacing: 50) {
                atlysLogoView
                carouselBody(tileSide: tileSide, centerInset: centerInset)
                pageControl
            }
        }
        .frame(minHeight: 80,
               idealHeight: maxDefaultHeight,
               maxHeight: .infinity)
        
        // above min frame height will be 80 and max will be 250 we can change accoding to the need which makes it dynamic in between the bounds if we add any views above or below
    }
}

// MARK: - Subviews
private extension CarouselView {
    func carouselBody(tileSide: CGFloat, centerInset: CGFloat) -> some View {
        ZStack {
            GeometryReader { _ in
                let itemWidth = tileSide
                
                HStack(spacing: 0) {
                    ForEach(Array(viewModel.items.enumerated()), id: \.offset) { index, item in
                        carouselCard(item: item, index: index, itemWidth: itemWidth, centerInset: centerInset)
                    }
                }
                .frame(width: itemWidth * CGFloat(max(viewModel.items.count, 1)),
                       height: itemWidth,
                       alignment: .leading)
                .offset(x: viewModel.offsetForCurrentIndex(itemWidth: itemWidth, centerInset: centerInset)
                        + viewModel.dragOffset)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            viewModel.handleDragChange(value)
                        }
                        .onEnded { value in
                            viewModel.handleDragEnd(value, itemWidth: itemWidth, centerInset: centerInset)
                        }
                )
            }
        }
        .frame(height: tileSide)
    }
    
    func carouselCard(item: CarouselItem, index: Int, itemWidth: CGFloat, centerInset: CGFloat) -> some View {
        let scale = viewModel.scaleForItem(index: index, itemWidth: itemWidth, centerInset: centerInset)
        let z = viewModel.zIndexForItem(index: index, itemWidth: itemWidth, centerInset: centerInset)
        
        return ZStack(alignment: .topTrailing) {
            Image(item.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: itemWidth, height: itemWidth)
                .clipped()
                .cornerRadius(12)
            
            VStack {
                HStack {
                    Spacer()
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.white)
                        .background(
                            Circle().fill(Color.black.opacity(0.4))
                        )
                        .padding(8)
                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.title)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Text("12K+ Visas on Atlys")
                        .font(.subheadline)
                        .foregroundColor(.white)
                        .padding(.vertical, 4)
                        .padding(.horizontal, 8)
                        .background(Color.blue.opacity(0.8))
                        .cornerRadius(8)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .scaleEffect(scale)
        .zIndex(z)
        .animation(.interactiveSpring(response: 0.35,
                                      dampingFraction: 0.8,
                                      blendDuration: 0.2),
                   value: viewModel.currentIndex)
    }
    
    var pageControl: some View {
        HStack(spacing: 6) {
            ForEach(0..<viewModel.items.count, id: \.self) { index in
                Circle()
                    .fill(index == viewModel.currentIndex ? Color.primary : Color.secondary.opacity(0.4))
                    .frame(width: 8, height: 8)
                    .animation(.easeInOut(duration: 0.2), value: viewModel.currentIndex)
            }
        }
    }
    
        var atlysLogoView: some View {
            VStack(spacing: 4) {
                HStack(spacing: 0) {
                    Text("atl")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.black)
                    
                    ZStack(alignment: .top) {
                        // The "ys"
                        Text("ys")
                            .font(.system(size: 36, weight: .bold))
                            .foregroundColor(.black)
                        
                        // Blue line + airplane symbol
                        HStack(spacing: 2) {
                            Rectangle()
                                .fill(Color.blue)
                                .frame(width: 20, height: 2)
                            
                            Image(systemName: "airplane")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 16, height: 16)
                                .foregroundColor(.black)
                                .rotationEffect(.degrees(0))
                                .padding(.top, -1)
                        }
                        .offset(y: 0)
                    }
                }
                
                Text("visas on time")
                    .font(.system(size: 16)).bold()
                    .foregroundColor(.blue)
                    .padding(.top, 4)
            }
            .padding()
        }
    }
