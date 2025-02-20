//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 17/02/25.
//

import SwiftUI

struct EndView: View {
    
    @StateObject private var gameController = GameController.shared
    @State var showHomeView: Bool = false
    
    var body: some View {
        ZStack(){
            Color.colors.red3
                .ignoresSafeArea()
            
            VStack {
                ZStack(){
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color(.blue4), style: StrokeStyle(lineWidth: 4, dash: [6]))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(12)
                    
                    Text("Everything is ready, thank you so much! Now our party is about to start, and you can join us to have fun too.")
                        .foregroundStyle(Color.white)
                        .font(.system(size: 24, weight: .regular, design: .rounded))
                        .padding(24)
                }
                .frame(maxWidth:.infinity, maxHeight: 116)
                .background(Color(.blue2))
                .cornerRadius(20)
        
                Spacer()
                Button {
                    gameController.resetPathGame = true
                    gameController.resetGame()
                    showHomeView = true
                    
                } label: {
                    ZStack{
                        Color.colors.green2
                        HStack(spacing: 16){
                            Text("Reset Game")
                            Image(systemName: "arrow.trianglehead.counterclockwise.rotate.90")
                        }
                        .foregroundStyle(Color.white)
                        .font(.system(size: 24, weight: .semibold, design: .rounded))
                        
                    }
                    .frame(width: 296, height:  66)
                    .clipShape(.rect(cornerRadius: 10))
                    .overlay {
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(.white, lineWidth: 4)
                    }
                }

            }
            .padding(56)
            
        }
        .navigationDestination(isPresented: $showHomeView) {
            HomeView()
                .navigationBarBackButtonHidden(true)
        }
    }
}

#Preview {
    EndView()
}
