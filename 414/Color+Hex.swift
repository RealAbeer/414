//
//  Color+Hex.swift
//  414
//
//  Created by Abeer Alshabrami on 10/2/25.
//

import SwiftUI

extension Color {
    init(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)

        let r, g, b, a: Double

        switch hexSanitized.count {
        case 6: // RRGGBB
            r = Double((rgb >> 16) & 0xFF) / 255.0
            g = Double((rgb >> 8) & 0xFF) / 255.0
            b = Double(rgb & 0xFF) / 255.0
            a = 1.0
        case 8: // RRGGBBAA (الأخيرة للشفافية)
            r = Double((rgb >> 24) & 0xFF) / 255.0
            g = Double((rgb >> 16) & 0xFF) / 255.0
            b = Double((rgb >> 8) & 0xFF) / 255.0
            a = Double(rgb & 0xFF) / 255.0
        case 3: // RGB المختصرة (#F1B → #FF11BB)
            let rHex = (rgb >> 8) & 0xF
            let gHex = (rgb >> 4) & 0xF
            let bHex = rgb & 0xF
            r = Double(rHex * 17) / 255.0
            g = Double(gHex * 17) / 255.0
            b = Double(bHex * 17) / 255.0
            a = 1.0
        default:
            r = 1.0; g = 1.0; b = 1.0; a = 1.0 // fallback: أبيض
        }

        self.init(.sRGB, red: r, green: g, blue: b, opacity: a)
    }
}
