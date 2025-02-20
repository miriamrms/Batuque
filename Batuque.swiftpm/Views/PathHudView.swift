//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 19/02/25.
//

import SwiftUI

struct PathtHudView: View {
    var body: some View {
        ZStack(alignment: .topTrailing){
            Color.clear
            ZStack(){
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color(.blue4), style: StrokeStyle(lineWidth: 4, dash: [6]))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(12)
                
                Text("Trace the path of the Bumba Meu Boi and Porta-Estandarte to the King and Queen. Stay inside the marked area.")
                    .foregroundStyle(Color.white)
                    .font(.system(size: 24, weight: .regular, design: .rounded))
                    .padding(24)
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
    PathtHudView()
}
