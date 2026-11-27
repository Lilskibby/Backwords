//
//  HomeScreen.swift
//  Backwords
//
//  Opening screen for Backwords app
//
//  Created by Max Klot on 11/27/26.
//

import SwiftUI

struct HomeScreen: View {
    //private state for logo animations
    @State private var logoOpacity = 0.0
    @State private var logoScale = 1.0
    @State private var logoOffsetX = 0.0
    @State private var logoOffsetY = 0.0
    
    var body: some View {
        //Logo image, fade in and move up
        Image("backwords idea 2")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .scaleEffect(logoScale)
            .opacity(logoOpacity)
            .offset(x: logoOffsetX, y: logoOffsetY)
            .onAppear {
                withAnimation(.easeIn (duration: 1.5)){
                    logoOpacity = 1.0
                } completion: {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.4)){
                        logoOffsetY = -100
                        logoScale = 1.1
                    }
                }
            }
            
    
    }
}

#Preview {
    HomeScreen()
}
