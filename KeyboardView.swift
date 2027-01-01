import SwiftUI

struct KeyboardView: View {
    @State private var text = ""
    @State private var english = false

    private var rows: [[String]] {
        english
        ? [["Q","W","E","R","T","Y","U","I","O","P"],["A","S","D","F","G","H","J","K","L"],["Z","X","C","V","B","N","M"]]
        : [["Й","Ц","У","К","Е","Н","Г","Ш","Щ","З"],["Ф","Ы","В","А","П","Р","О","Л","Д"],["Я","Ч","С","М","И","Т","Ь"]]
    }

    var body: some View {
        VStack(spacing: 5) {
            Text(text.isEmpty ? "WristKey" : text)
                .font(.system(size: 12))
                .lineLimit(2)
                .frame(maxWidth: .infinity, minHeight: 34)
            ForEach(rows.indices, id: \.self) { index in
                HStack(spacing: 3) {
                    ForEach(rows[index], id: \.self) { key in
                        Button(key) { text += key.lowercased() }
                            .font(.system(size: 11, weight: .medium))
                            .frame(maxWidth: .infinity)
                            .buttonStyle(.bordered)
                    }
                }
            }
            HStack(spacing: 5) {
                Button("RU/EN") { english.toggle() }.font(.system(size: 10))
                Button("⌫") { if !text.isEmpty { text.removeLast() } }
                Button("Пробел") { text += " " }.font(.system(size: 10))
                Button("Очистить") { text = "" }.font(.system(size: 10))
            }
            .buttonStyle(.bordered)
        }
        .padding(6)
    }
}
