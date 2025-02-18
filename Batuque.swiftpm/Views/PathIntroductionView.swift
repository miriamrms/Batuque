//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 12/02/25.
//

import SwiftUI

struct PathIntroductionView: View {
    
    @StateObject private var gameController = GameController.shared
    
    let estandardeText: [String] = [
        "Congratulations, the Bumba Meu Boi looks BEAUTIFUL!! Now he went to meet the Porta-Estandarte, the character who carries the Flag that represents the ‘bloco’ through the streets.",
        "Oh no!! They’re lost! Can you help them find the right way to the party? The king and queen are already waiting for them."
    ]
    
    @State var textIndex: Int = 0
    
    @Binding var showPathIntroduction: Bool
    
    var body: some View {
        ZStack(alignment: .leading){
            Color.colors.blue3
                .opacity(0.9)
                .ignoresSafeArea()
            VStack(){
                
                HStack(alignment: .bottom ,spacing: 0){
                    if let image = gameController.image {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 380)
                    }
                    
                    Image("portaEstandarde")
                }
                Spacer()
                ZStack(){
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.colors.blue2, style: StrokeStyle(lineWidth: 4, dash: [6]))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(12)
                    
                    Text(estandardeText[textIndex])
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(Color.black)
                        .font(.system(size: 24, weight: .regular, design: .rounded))
                        .padding(24)
                    Button {
                        if textIndex == 1 {
                            withAnimation {
                                showPathIntroduction = false
                            }
                        }
                        else{
                            withAnimation {
                                textIndex = textIndex + 1
                            }
                        }
                        
                    } label: {
                        Image("lighterBlueArrow")
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                    .padding(24)
                }
                .frame(maxWidth: .infinity, maxHeight: 141)
                .background(Color.colors.blue5)
                .cornerRadius(20)
                .padding(.trailing, 58)
                
                
                
            }
            .padding(.leading, 58)
            .padding(.top, 76)
            .padding(.bottom, 60)
        }
        .ignoresSafeArea()
    }
}

#Preview {
    PathIntroductionView(showPathIntroduction: .constant(true))
}
