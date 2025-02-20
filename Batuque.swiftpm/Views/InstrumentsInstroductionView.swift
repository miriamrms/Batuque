//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 14/02/25.
//

import SwiftUI

struct InstrumentsInstroductionView: View {
    let mestreText: [String] = [
        "Perfect! Now all the characters are here. We just need the music to start the party.",
        "This is the “Mestre”, who with his whistle and cane, leads the whole celebration. Help him place all the instruments in the marked spots."
    ]
    
    @State var textIndex: Int = 0
    
    @Binding var showInstrumentsIntroduction: Bool
    
    var body: some View {
        ZStack(alignment: .leading){
            Color.colors.blue3
                .opacity(0.9)
                .ignoresSafeArea()
            VStack(){
                
                Image("mestre")
                    .padding(.top, 50)
                Spacer()
                ZStack(){
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.colors.blue2, style: StrokeStyle(lineWidth: 4, dash: [6]))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(12)
                    
                    Text(mestreText[textIndex])
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(Color.black)
                        .font(.system(size: 24, weight: .regular, design: .rounded))
                        .padding(24)
                    Button {
                        if textIndex == 1 {
                            withAnimation {
                                showInstrumentsIntroduction = false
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
    InstrumentsInstroductionView(showInstrumentsIntroduction: .constant(true))
}
