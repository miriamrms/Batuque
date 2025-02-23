//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 11/02/25.
//

import SwiftUI

struct CabocloView: View {
    
    let cabocloText: [String] = [
        "Hey! I'm the Caboclo de Lança, warrior and protector of the Maracatu Rural tradition.",
        "Maracatu Rural is a cultural manifestation from the countryside of Pernambuco, a state in Brazil. It is a celebration that is part of Carnival and blends rhythms and colors with the strength of the countryside, honoring a hardworking and warrior people.",
        "Every Carnival, which is a big Brazilian celebration, we take to the streets in ‘blocos’: groups of people dressed in colorful, decorated clothes, playing instruments and dancing, spreading joy and fun throughout the streets.",
        "I’m from the Bloco Batuque, and we need your help to prepare for the party! I’ll tell you the story as we go along. Let’s go!"
    ]
    
    @State var textIndex: Int = 0
    
    @State var nextViewActivated: Bool = false
    
    var body: some View {
        ZStack(alignment: .bottom){
            Color.colors.blue2
                .ignoresSafeArea()
            Image("cabocloBg")
                .resizable()
                .scaledToFill()
                .padding(28)
            
            //Dialogue view and logic
            ZStack(){
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.colors.blue4, style: StrokeStyle(lineWidth: 4, dash: [6]))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(12)
                
                Text(cabocloText[textIndex])
                    .foregroundStyle(Color.white)
                    .font(.system(size: 24, weight: .regular, design: .rounded))
                    .padding(24)
                Button {
                    if textIndex == 3 {
                        nextViewActivated = true
                    }
                    else{
                        textIndex = textIndex + 1
                    }
                    
                } label: {
                    Image("darkerBlueArrow")
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                .padding(24)
                
            }
            .frame(maxWidth: .infinity, maxHeight: 175, alignment: .bottom)
            .background(Color.colors.blue2)
            .cornerRadius(20)
            .navigationDestination(isPresented: $nextViewActivated) {
                PaintGameView()
                    .navigationBarBackButtonHidden(true)
            }
            .padding(57)
            
        }
        .ignoresSafeArea()
    }
    
    
}

#Preview {
    CabocloView()
}
