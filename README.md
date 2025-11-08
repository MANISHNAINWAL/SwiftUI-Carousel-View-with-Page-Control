# 📱 SwiftUI CarouselView

A fully interactive, animated carousel built in **SwiftUI**.  
This carousel displays square (1:1) cards that zoom in when centered, supports smooth drag gestures, and dynamically resizes when embedded in other layouts.

---

## 🚀 Features

- Smooth horizontal scrolling with **interactive spring animation**  
- Center card **zooms in** for emphasis  
- Side cards shrink and stay aligned (no gaps)  
- Dynamically resizes with parent layout — **no fixed height constraint**  
- Customizable card content (image, title, subtitle, overlay icons)  
- Built-in **page indicator** and custom **Atlys logo view**

---

## 🧩 Components

### `CarouselView`
Main SwiftUI view that renders the carousel.

```swift
CarouselView(items: [CarouselItem])
Default height: ~250 pts

Card aspect ratio: 1:1

Resizes dynamically when combined with other views in a parent layout

CarouselItem

A simple model representing each carousel card.

struct CarouselItem {
    let imageName: String
    let title: String
}

CarouselViewModel

Handles the state and logic for:

Current card index

Drag gesture tracking

Scaling and z-index logic

Spring animations on drag release

⚙️ Behavior & Layout Rules

Default height: 250 pts
(maxDefaultHeight = 250)

Dynamic resizing:
The carousel does not enforce a fixed height.
It adapts to available vertical space from the parent view.

.frame(maxHeight: maxDefaultHeight)


This ensures that when additional fixed-height views (e.g., headers, footers) are added, the carousel shrinks automatically to fit within the layout.

Aspect ratio:
Cards are always square, ensuring visual consistency.

🖼️ Example Usage
VStack {
    Text("Popular Destinations")
        .font(.title.bold())

    CarouselView(items: [
        CarouselItem(imageName: "usa", title: "USA"),
        CarouselItem(imageName: "uk", title: "UK"),
        CarouselItem(imageName: "france", title: "France"),
        CarouselItem(imageName: "japan", title: "Japan")
    ])

    Text("More coming soon...")
        .font(.subheadline)
        .padding(.top, 20)
}
.padding()


The carousel will automatically scale down if the parent VStack height is constrained by the surrounding content.

🧠 Implementation Highlights

GeometryReader calculates available height dynamically.

DragGesture smoothly updates offsets and snaps to the nearest card on release.

Scale and z-index are computed per item for realistic 3D-like depth.

Animation: Uses interactiveSpring for fluid, natural motion.

🪄 Customization

You can adjust:

maxDefaultHeight → change overall carousel height

maxZoomScale → control zoom intensity of the center card

Colors, fonts, and overlays within carouselCard

📦 Dependencies

SwiftUI (no external libraries)

🧾 License

This project is free to use and modify for learning or integration purposes.

Author:
Manish Nainwal
SwiftUI Carousel Component – Version 1.0
