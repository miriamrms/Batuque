//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 17/02/25.
//

import SwiftUI

struct EndView: View {
    
    @StateObject private var gameController = GameController.shared
    let soundPlayer = SoundPlayer()
    @State var showHomeView: Bool = false
    
    
    var body: some View {
        ZStack(){
            Color.colors.blue3
                .ignoresSafeArea()
            
            ZStack{
                Image("cenario")
                    .resizable()
                    .scaledToFill()
                //GeometryReader to position the characters
                GeometryReader { proxy in
                    //Queen and King
                    Image("royalty")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: proxy.size.width * 0.10)
                        .position(x: proxy.size.width * 0.37, y: (proxy.size.height * 0.3))
                    //BoiBumbá
                    if let image = gameController.boiImage {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: proxy.size.width * 0.14)
                            .position(x: proxy.size.width * 0.38, y: (proxy.size.height * 0.44))
                    }
                    //Gongue
                    Image("droppedGongue")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: proxy.size.width * 0.09)
                        .position(x: proxy.size.width * 0.45, y: (proxy.size.height * 0.55))
                    //Tarol
                    Image("droppedTarol")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: proxy.size.width * 0.12)
                        .position(x: proxy.size.width * 0.34, y: (proxy.size.height * 0.62))
                    //Ganza
                    Image("droppedGanza")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: proxy.size.width * 0.09)
                        .position(x: proxy.size.width * 0.22, y: (proxy.size.height * 0.6))
                    //Estandarde
                    Image("portaEstandarde")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: proxy.size.width * 0.26)
                        .position(x: proxy.size.width * 0.53, y: (proxy.size.height * 0.7))
                    //Mestre
                    Image("mestre")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: proxy.size.width * 0.15)
                        .position(x: proxy.size.width * 0.31, y: (proxy.size.height * 0.83))
                    //Caboblo
                    Image("caboclo")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: proxy.size.width * 0.20)
                        .position(x: proxy.size.width * 0.88, y: (proxy.size.height * 0.7))
                    //Bumbo
                    Image("droppedBumbo")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: proxy.size.width * 0.1)
                        .position(x: proxy.size.width * 0.7, y: (proxy.size.height * 0.8))
                    //Trumpet
                    Image("droppedTrompete")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: proxy.size.width * 0.12)
                        .position(x: proxy.size.width * 0.12, y: (proxy.size.height * 0.8))
                }
            }
            .cornerRadius(20)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(30)
            
            VStack {
                ZStack(){
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color(.blue4), style: StrokeStyle(lineWidth: 4, dash: [6]))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(12)
                    
                    Text("Everything is ready, thank you so much! You contributed to the preservation and strengthening of our culture, keeping the tradition alive.\nNow our party is about to start, and you can join us to have fun too.")
                        .foregroundStyle(Color.white)
                        .font(.system(size: 24, weight: .regular, design: .rounded))
                        .padding(24)
                }
                .frame(maxWidth:.infinity, maxHeight: 140)
                .background(Color(.blue2))
                .cornerRadius(20)
                
                Spacer()
                Button {
                    soundPlayer.stopSound()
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
        .ignoresSafeArea()
        .navigationDestination(isPresented: $showHomeView) {
            HomeView()
                .navigationBarBackButtonHidden(true)
        }
        .onAppear() {
            soundPlayer.playSound(name: "condado", type: "mp3")
        }
    }
}

#Preview {
    EndView()
}
