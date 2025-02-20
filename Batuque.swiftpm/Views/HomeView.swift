//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 10/02/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack(alignment: .trailing){
            Color.colors.blue2
                .ignoresSafeArea()
            Image("homeBg")
                .resizable()
                .scaledToFill()
                .padding(28)
            
            VStack(spacing: 56){
                
                NavigationLink{
                    CabocloView()
                        .ignoresSafeArea(.all)
                        .navigationBarBackButtonHidden(true)
                        
                } label: {
                    ZStack{
                        Color.colors.green2
                        HStack(spacing: 16){
                            Text("Play")
                            Image(systemName: "play.fill")
                        }
                        .foregroundStyle(Color.white)
                        .font(.system(size: 36, weight: .semibold, design: .rounded))
                        
                    }
                    .frame(width: 296, height:  100)
                    .clipShape(.rect(cornerRadius: 10))
                    .overlay {
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(.white, lineWidth: 6)
                    }
                }
                
                NavigationLink{
                    CreditsView()
                        .navigationBarBackButtonHidden(true)
                } label: {
                    ZStack{
                        Color.colors.creditsButton
                        Text("Credits")
                        .foregroundStyle(Color.white)
                        .font(.system(size: 36, weight: .semibold, design: .rounded))
                        
                    }
                    .frame(width: 296, height:  100)
                    .clipShape(.rect(cornerRadius: 10))
                    .overlay {
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(.white, lineWidth: 6)
                    }
                    
                }
                
            }
            .padding(.trailing, 85)
        }
        
    }
}

#Preview {
    HomeView()
}
