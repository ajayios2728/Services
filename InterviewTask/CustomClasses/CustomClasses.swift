//
//  CustomClasses.swift
//  InterviewTask
//
//  Created by SCT on 29/12/25.
//

import Foundation
import SwiftUI



var IconWidth = Device.screen.width / 16
var IconHeight = Device.screen.width / 16

func AppThemeIcon(imageName: ImageResource,
                Width: CGFloat = IconWidth, Height: CGFloat = IconHeight,
                InnerPadding: CGFloat = 0, OuterPadding: CGFloat = 0,
                IsRounded: Bool = true,
                CornerRadius: CGFloat = 20, Corners: UIRectCorner = .allCorners,
                  IconColor: UIColor = UIColor.icon, BackGroundColor: UIColor = .clear,
                  RenderingMode: Image.TemplateRenderingMode = .template) -> some View {
    
    let IconSize: CGFloat = (Width == Height) ? Width : min(Width, Height)
    
    let CustomImage = Image(imageName)
        .renderingMode(RenderingMode)
        .resizable()
        .scaledToFit()
        .frame(width: IconSize, height: IconSize)
        .foregroundStyle(Color(IconColor))
        .padding(InnerPadding)
        .background(Color(BackGroundColor))
        .padding(OuterPadding)

    
    return CustomImage
    
}

extension View {
    
    var ScreenWidth : CGFloat {
        Device.screen.width
    }
    var ScreenHeight : CGFloat {
        Device.screen.height
    }
    
    func ElevateView(cornerRadius: CGFloat = 2, X: CGFloat = 0, Y: CGFloat = 0, color: Color = .white, IsOnlyBottom: Bool = true, shadowRadius: CGFloat = 1, shadowColor: UIColor = .gray, shadowOpasity: Double = 0.4) -> some View {
        
        self.background(
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(color)
                .offset(x: X, y: Y)
                .shadow(color: Color(shadowColor).opacity(shadowOpasity), radius: shadowRadius, x: 0, y: 0) // 👈 bottom only
        )
        
    }
    
}


class Device {
    static var screen = Device()
    #if os(watchOS)
    var width: CGFloat = WKInterfaceDevice.current().screenBounds.size.width
    var height: CGFloat = WKInterfaceDevice.current().screenBounds.size.height
    #elseif os(iOS)
    var width: CGFloat = UIScreen.main.bounds.size.width
    var height: CGFloat = UIScreen.main.bounds.size.height
    #elseif os(macOS)
    var width: CGFloat? = NSScreen.main?.visibleFrame.size.width
    var height: CGFloat? = NSScreen.main?.visibleFrame.size.height
    #endif
}


func ConvertDateAndTime(_ isoDate: String) -> String {

    let isoFormatter = ISO8601DateFormatter()
    isoFormatter.formatOptions = [
        .withInternetDateTime,
        .withFractionalSeconds
    ]

    // Fallback for strings without fractional seconds
    let date = isoFormatter.date(from: isoDate)
        ?? ISO8601DateFormatter().date(from: isoDate)

    guard let finalDate = date else { return "" }

    let calendar = Calendar.current

    let timeFormatter = DateFormatter()
    timeFormatter.locale = Locale(identifier: "en_US_POSIX")
    timeFormatter.dateFormat = "h:mm a"
    timeFormatter.amSymbol = "AM"
    timeFormatter.pmSymbol = "PM"

    let timeString = timeFormatter.string(from: finalDate)

    if calendar.isDateInToday(finalDate) {
        return "Today, \(timeString)"
    }

    if calendar.isDateInTomorrow(finalDate) {
        return "Tomorrow, \(timeString)"
    }

    if calendar.isDateInYesterday(finalDate) {
        return "Yesterday, \(timeString)"
    }

    let dateFormatter = DateFormatter()
    dateFormatter.locale = Locale(identifier: "en_US_POSIX")
    dateFormatter.dateFormat = "dd/MM/yyyy"

    let dateString = dateFormatter.string(from: finalDate)
    return "\(dateString), \(timeString)"
}
