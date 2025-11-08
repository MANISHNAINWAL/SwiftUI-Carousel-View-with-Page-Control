//
//  CarouselViewModel.swift
//  WelcomeScreenCarousel
//
//  Created by Manish Nainwal on 07/11/25.
//
import SwiftUI
import Combine

// MARK: - ViewModel
final class CarouselViewModel: ObservableObject {
    @Published var currentIndex: Int = 0
    @Published var dragOffset: CGFloat = 0
    
    let items: [CarouselItem]
    private let maxZoomScale: CGFloat = 1.25
    
    init(items: [CarouselItem]) {
        self.items = items
        self.currentIndex = items.isEmpty ? 0 : items.count / 2
    }
    
    // MARK: - Computed Layout Helpers
    func clampedIndex(_ index: Int) -> Int {
        guard !items.isEmpty else { return 0 }
        return min(max(0, index), items.count - 1)
    }
    
    func offsetForCurrentIndex(itemWidth: CGFloat, centerInset: CGFloat) -> CGFloat {
        centerInset - (CGFloat(currentIndex) * itemWidth)
    }
    
    func scaleForItem(index: Int, itemWidth: CGFloat, centerInset: CGFloat) -> CGFloat {
        let baseOffset = -((offsetForCurrentIndex(itemWidth: itemWidth,
                                                  centerInset: centerInset) + dragOffset - centerInset) / itemWidth)
        let diff = CGFloat(index) - baseOffset
        let absDiff = min(abs(diff), 1.0)
        
        return 1 + (maxZoomScale - 1) * (1 - absDiff)
    }
    
    func zIndexForItem(index: Int, itemWidth: CGFloat, centerInset: CGFloat) -> Double {
        let baseOffset = -((offsetForCurrentIndex(itemWidth: itemWidth,
                                                  centerInset: centerInset) + dragOffset - centerInset) / itemWidth)
        let diff = abs(Double(index) - Double(baseOffset))
        return 10 - diff
    }
    
    // MARK: - Gesture Handlers
    func handleDragChange(_ value: DragGesture.Value) {
        dragOffset = value.translation.width
    }
    
    func handleDragEnd(_ value: DragGesture.Value, itemWidth: CGFloat, centerInset: CGFloat) {
        let predicted = value.predictedEndTranslation.width
        let totalOffset = offsetForCurrentIndex(itemWidth: itemWidth, centerInset: centerInset) + predicted
        let rawIndex = -((totalOffset - centerInset) / itemWidth)
        let nearest = clampedIndex(Int(round(rawIndex)))
        
        withAnimation(.interactiveSpring(response: 0.45,
                                         dampingFraction: 0.85,
                                         blendDuration: 0.25)) {
            currentIndex = nearest
            dragOffset = 0
        }
    }
}
