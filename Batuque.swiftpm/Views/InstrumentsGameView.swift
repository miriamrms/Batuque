//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 10/02/25.
//

import SwiftUI

struct InstrumentsGameView: View {
    
    @State var instruments: [Instruments] = [.bumbo,.tarol,.ganza,.gongue,.trompete]
    @State var instrumentsDropped: [Instruments] = []
    
    @State var showInstrumentsIntroduction: Bool = true
    
    var body: some View {
        ZStack(alignment: .leading){
            Color.colors.blue2
                .ignoresSafeArea()
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.colors.blue5)
                .padding(28)
            
            HStack{
                ZStack(){
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.colors.blue4, style: StrokeStyle(lineWidth: 4, dash: [6]))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(12)
                    VStack(spacing: 32){
                        ForEach(Instruments.allCases, id: \.self){ instrument in
                            VStack{
                                Image(instrument.instrumentsImage)
                                    .draggable(instrument.instrumentsImage){
                                        Image(instrument.instrumentsImage)
                                            .opacity(0.5)
                                    }
                            }
                            .background(Color.white)
                            .frame(maxWidth: 100, maxHeight: 100)
                            .cornerRadius(20)
                            
                        }
                    }
                    
                }
                .frame(maxWidth: 165, maxHeight: 738)
                .background(Color.colors.blue2)
                .cornerRadius(20)
                .padding(60)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
        .overlay{
            if showInstrumentsIntroduction{
                InstrumentsInstroductionView(showInstrumentsIntroduction: $showInstrumentsIntroduction)
            }
        }
    }
}

#Preview {
    InstrumentsGameView()
}
