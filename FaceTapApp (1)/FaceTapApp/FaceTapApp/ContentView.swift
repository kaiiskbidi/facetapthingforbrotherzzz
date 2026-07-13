import SwiftUI

struct ContentView: View {

    // Which face is currently showing.
    // 1 = default / app open
    // 3 = shown while long-pressing (held down)
    // 2 = double tap
    // 5 = triple tap
    // 6 = quadruple tap (last image)
    @State private var currentFace: Int = 1
    @State private var isHolding: Bool = false

    var body: some View {
        ZStack {
            Image(isHolding ? "Face3" : "Face\(currentFace)")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.12), value: isHolding)
                .animation(.easeInOut(duration: 0.12), value: currentFace)
        }
        // Order matters: SwiftUI matches from the most specific
        // (highest tap count) gesture down to the simplest.
        .onTapGesture(count: 4) {
            currentFace = 6
        }
        .onTapGesture(count: 3) {
            currentFace = 5
        }
        .onTapGesture(count: 2) {
            currentFace = 2
        }
        .onTapGesture(count: 1) {
            currentFace = 1
        }
        // Long press: shows Face3 for as long as the finger is held down,
        // then reverts back to whatever face was showing before.
        .onLongPressGesture(
            minimumDuration: 0.25,
            maximumDistance: 50,
            pressing: { pressing in
                isHolding = pressing
            },
            perform: {
                // no-op: the "pressing" closure above drives the visual state
            }
        )
    }
}

#Preview {
    ContentView()
}
