//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 20/02/25.
//

import SwiftUI

struct InstrumentsHudView: View {
    
    @Binding var showInstrumentName: Bool
    @Binding var droppedInstrument: String
    
    var body: some View {
        ZStack(alignment: .topTrailing){
            Color.clear
            ZStack(){
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color(.blue4), style: StrokeStyle(lineWidth: 4, dash: [6]))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(12)
                
                if showInstrumentName{
                    Text("This is a \(droppedInstrument).")
                        .foregroundStyle(Color.white)
                        .font(.system(size: 24, weight: .regular, design: .rounded))
                        .padding(24)
                }
                else{
                    Text("Drag the instruments and drop them in the correct places.")
                        .foregroundStyle(Color.white)
                        .font(.system(size: 24, weight: .regular, design: .rounded))
                        .padding(24)
                }
            }
            .frame(maxWidth: 680, maxHeight: 116)
            .background(Color(.blue2))
            .cornerRadius(20)
            .padding(.trailing, 56)
            .padding(.top, 56)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
    }
}

#Preview {
    InstrumentsHudView(showInstrumentName: .constant(true), droppedInstrument: .constant("wsas"))
}
