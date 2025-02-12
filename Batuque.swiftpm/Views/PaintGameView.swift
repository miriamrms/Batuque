//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 10/02/25.
//

import SwiftUI

struct PaintGameView: View {
    
    @StateObject private var gameController = GameController.shared
    
    var body: some View {
        ZStack{
            Color(.blue2)
                .ignoresSafeArea()
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.blue5))
                .padding(28)
            HStack{
                VStack{
                    Canvas{ context, size in
                        for line in gameController.lines {
                            var path = Path()
                            path.addLines(line.points)
                            context.stroke(path,
                                           with: .color(line.color),
                                           style: StrokeStyle(lineWidth: line.lineWidth, lineCap: .round, lineJoin: .round))
                        }
                    }
                    .frame(width: 795, height: 530)
                    .gesture(
                        DragGesture(minimumDistance: 0, coordinateSpace: .local)
                            .onChanged({value in
                                let newPoint = value.location
                                gameController.currLine.points.append(newPoint)
                                gameController.lines.append(gameController.currLine)
                            })
                            .onEnded({ value in
                                gameController.currLine = Line(points: [], color: gameController.colorSelected.colorCode, lineWidth: gameController.sizeSelected)
                            })
                    )
                    .mask(
                        Image("paintMask")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    )
                    .background(
                        ZStack{
                            Color(.white)
                            Image("paintBg")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        }
                    )
                    .overlay {
                        Rectangle()
                            .stroke(Color(.blue1), lineWidth: 4)
                    }
                    ZStack(){
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color(.blue4), style: StrokeStyle(lineWidth: 4, dash: [6]))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .padding(12)
                        
                        Text("Complete the painting as you like or follow the reference, using the colors of the Pernambuco flag. When finished, tap ✓ to continue.")
                            .foregroundStyle(Color.white)
                            .font(.system(size: 24, weight: .regular, design: .rounded))
                            .padding(24)
                    }
                    .frame(maxWidth: .infinity, maxHeight: 141, alignment: .bottom)
                    .background(Color(.blue2))
                    .cornerRadius(20)
                }
                .frame(maxWidth: 795)
                .padding(.leading, 58)
                Spacer()
                VStack{
//                    ZStack{
//                        Color(.white)
//                        Image("paintCompleted")
//                            .resizable()
//                            .scaledToFit()
//                    }
//                    .overlay {
//                        Rectangle()
//                            .stroke(Color(.blue1), lineWidth: 4)
//                    }
                    VStack{
                        
                    }
                    HStack{
                        
                    }
                    HStack{
                        
                        Button {
                            gameController.lines.removeAll()
                        } label: {
                            ZStack{
                                Color(.blue3)
                                HStack(spacing: 16){
                                    Image(systemName: "arrow.trianglehead.counterclockwise")
                                }
                            }
                            .frame(width: 100, height:  100)
                            .clipShape(.rect(cornerRadius: 20))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(.blue2), lineWidth: 4)
                            }
                        }
                        
                        Button {
                            
                        } label: {
                            ZStack{
                                Color(.green2)
                                HStack(spacing: 16){
                                    Image(systemName: "checkmark")
                                }
                            }
                            .frame(width: 100, height:  100)
                            .clipShape(.rect(cornerRadius: 20))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(.green1), lineWidth: 4)
                            }
                        }

                        
                        
                    }
                    .foregroundStyle(Color.white)
                    .font(.system(size: 36, weight: .semibold, design: .rounded))
                }
            }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    PaintGameView()
}
