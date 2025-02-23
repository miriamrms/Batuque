//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 10/02/25.
//

import SwiftUI

struct InstrumentsGameView: View {
    
    let soundPlayer = SoundPlayer()
    
    @State var nextViewActivated: Bool = false
    
    @State var instruments: [Instruments] = [.tarol,.bumbo,.gongue,.ganza,.trompete]
    @State var instrumentsDropped: [Instruments] = []
    
    @State var showInstrumentsIntroduction: Bool = true
    
    @State var droppedInstruments: String = ""
    @State var showInstrumentsName: Bool = false
    
    @State private var dropItemWorkItem: DispatchWorkItem?
    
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
                        //Instruments to Drag
                        ForEach(Instruments.allCases, id: \.self){ instrument in
                            if !instrumentsDropped.contains(instrument){
                                VStack{
                                    Image(instrument.instrumentsImage)
                                        .draggable(instrument.rawValue){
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
                }
                .frame(maxWidth: 165, maxHeight: 738)
                .background(Color.colors.blue2)
                .cornerRadius(20)
                .padding(.leading, 60)
                .padding(.trailing, 28)
                
                HStack(spacing: 20){
                    //Instruments to Drop
                    ForEach(instruments, id: \.self){ instrument in
                        Image(instrumentsDropped.contains(instrument) ? instrument.droppedImage : instrument.imagePlaceholder) // If the instrument is contained in the array, change the image to the one with the colored instrument.
                            .offset(y: instrument.instrumentOffset)
                            .dropDestination(for: String.self){ items, location in
                                if items.first == instrument.rawValue{
                                    instrumentsDropped.append(instrument) //if is the right instrument
                                    print(instrument.rawValue)
                                    soundPlayer.playSound(name: instrument.soundName, type: "mp3")
                                    droppedInstruments = instrument.rawValue
                                    showInstrumentsName = true
                                    dropItemWorkItem?.cancel()
                                    dropItemWorkItem = DispatchWorkItem {
                                        withAnimation {
                                            showInstrumentsName = false
                                        }
                                    }
                                    if let dropItemWorkItem = dropItemWorkItem {
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 4, execute: dropItemWorkItem)
                                    }
                                    
                                    if instrumentsDropped.count == 5 {
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 3){
                                            withAnimation {
                                                nextViewActivated = true
                                            }
                                        }
                                    }
                                    return true
                                }
                                else{
                                    soundPlayer.playSound(name: "error", type: "mp3") // if is the wrong instrument
                                    return false
                                }
                            }
                    }
                }
                
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
        .overlay{
            InstrumentsHudView(showInstrumentName: $showInstrumentsName, droppedInstrument: $droppedInstruments)
            if showInstrumentsIntroduction{
                InstrumentsInstroductionView(showInstrumentsIntroduction: $showInstrumentsIntroduction)
            }
        }
        .navigationDestination(isPresented: $nextViewActivated) {
            EndView()
                .navigationBarBackButtonHidden(true)
        }
    }
}

#Preview {
    InstrumentsGameView()
}
