//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 10/02/25.
//

import SwiftUI

struct CreditsView: View {
    
    let appOwner: String = "The Batuque app was created by Miriam Mendes in Recife, Pernambuco, Brazil, in February 2025."
    let inspiration: String = """
In rural maracatu, the “batuque” is the fundamental percussion rhythm that accompanies the dances and celebrations.

This app was inspired by the moments I spend with my 5-year-old brother, who is passionate about music, Boi Bumbá, and Maracatu. Together, we have fun with games that help develop his fine motor skills through activities like painting, tracing, and dragging objects.
"""
    var body: some View {
        ZStack(alignment: .top){
            Color.colors.blue3
                .ignoresSafeArea()
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.colors.blue2)
                .padding(28)
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.colors.blue4, style: StrokeStyle(lineWidth: 4, dash: [6]))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(56)
            ScrollView(.vertical){
                VStack(alignment: .leading, spacing: 20){
                    ZStack{
                        Image("credits")
                        NavigationLink{
                            HomeView()
                                .navigationBarBackButtonHidden(true)
                        }label: {
                            Image("darkerBlueArrow")
                                .rotationEffect(.degrees(180))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .padding(.top, 32)
                    
                    HStack{
                        VStack(alignment: .leading){
                            Text(appOwner)
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                            Text(inspiration)
                                .font(.system(size: 16, weight: .regular, design: .rounded))
                            
                        }
                        .padding(.trailing, 30)
                        
                        Spacer()
                        
                        Image("bumbo2")
                    }
                    
                    //Section from enum Credits
                    ForEach(Credits.allCases, id: \.self){ credit in
                        VStack(alignment: .leading, spacing: 12){
                            Text(credit.rawValue)
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                            Text(credit.instrumentsImage)
                                .font(.system(size: 20, weight: .regular, design: .rounded))
                        }
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            }
            .foregroundStyle(Color.white)
            .padding(88)
            
        }
        .ignoresSafeArea()
        
    }
}

#Preview {
    CreditsView()
}
