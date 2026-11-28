//
//  HomeScreen.swift
//  Backwords
//
//  Opening screen for Backwords app
//
//  Created by Max Klot on 11/27/26.
//

import SwiftUI

struct HomeView: View {
    //private state for logo animations
    @State private var logoOpacity = 0.0
    @State private var logoScale = 0.8
    @State private var logoOffsetX = 0.0
    @State private var logoOffsetY = 0.0
    
    //make buttons visible?
    @State private var showButtons = false
    
    var body: some View {
        VStack(spacing: 32) {
            //Logo image
            Image("backwords idea 2")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .scaleEffect(logoScale)
                .opacity(logoOpacity)
                .offset(x: logoOffsetX, y: logoOffsetY)
            
            //Buttons below logo
            VStack(spacing: 16){
                //Play Button
                Button("PLAY"){
                        //open sequential play view 
                }.buttonStyle(.home)
                
                //Instructions button
                Button("HOW TO PLAY"){
                        //open instructions view
                }.buttonStyle(.home(color: Color("Orange")))
                
            }.offset(x: 0, y: -60)
            .opacity(showButtons ? 1 : 0)
            .allowsHitTesting(showButtons)
        }.onAppear {
            //Fade-in
            withAnimation(.easeIn (duration: 1.5)){
                logoOpacity = 1.0
            } completion: {
                //Move up and scale x1.1 after
                withAnimation(.spring(response: 0.4, dampingFraction: 0.4)){
                    logoOffsetY = -60
                    logoScale = 0.9
                } completion: {
                    withAnimation(.easeOut (duration: 0.5)){
                        showButtons = true
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
    
}
