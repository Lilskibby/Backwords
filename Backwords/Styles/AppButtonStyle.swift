//
//  AppButtonStyle.swift
//  Backwords
//
//  Contains common button styling definitions
//
//  Created by Max Klot on 11/27/26.
//
import SwiftUI

struct AppButtonStyle: ButtonStyle{
    var color : Color = Color("Purple")
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.custom("Fredoka-Bold", size: 20).weight(.heavy))
            .padding(.vertical, 14)
            .padding(.horizontal, 32)
            .foregroundStyle(.white)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(color)
                    .shadow(color: color.opacity(0.4), radius : 6, y: 4)
            )
            .scaleEffect(configuration.isPressed ? 0.94 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
    }
    
    
}

//syntax helper - .home
//call with .home or .home(color : <color>)
extension ButtonStyle where Self == AppButtonStyle {
    static var home : AppButtonStyle { AppButtonStyle() }
    static func home(color : Color) -> AppButtonStyle { AppButtonStyle(color: color) }
}

