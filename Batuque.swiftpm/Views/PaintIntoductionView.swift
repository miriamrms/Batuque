//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 12/02/25.
//

import SwiftUI

struct PaintIntoductionView: View {
    
    let boiBumbaText: [String] = [
        "Maracatu Rural is interconnected with other elements of the popular culture, such as Bumba Meu Boi, which brings to this celebration a connection with nature and the countryside.",
        "The Bumba Meu Boi costume has bright colors, and he's having trouble getting it ready for the celebration. Shall we help? Paint his outfit and get him ready to shine in the Maracatu!"
    ]
    
    @State var textIndex: Int = 0
    
    @Binding var showPaintIntroduction: Bool
    
    var body: some View {
        ZStack(alignment: .leading){
            Color.colors.blue3
                .opacity(0.9)
                .ignoresSafeArea()
            VStack(alignment: .leading){
                
                Image("paintCompleted")
                    .frame(maxWidth: 795)
                    .background(Color.white)
                    .overlay {
                        Rectangle()
                            .stroke(Color.colors.blue1, lineWidth: 4)
                    }
                Spacer()
                //Dialogue view and logic
                ZStack(){
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.colors.blue2, style: StrokeStyle(lineWidth: 4, dash: [6]))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(12)
                    
                    Text(boiBumbaText[textIndex])
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(Color.black)
                        .font(.system(size: 24, weight: .regular, design: .rounded))
                        .padding(24)
                    Button {
                        if textIndex == 1 {
                            withAnimation {
                                showPaintIntroduction = false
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
    PaintIntoductionView(showPaintIntroduction: .constant(true))
}
