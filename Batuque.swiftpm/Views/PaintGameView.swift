//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 10/02/25.
//

import SwiftUI

struct PaintGameView: View {
    
    let soundPlayer = SoundPlayer()
    
    @StateObject private var gameController = GameController.shared
    @State var nextViewActivated: Bool = false
    @State var showPaintIntroduction: Bool = true
    @State var showImageReference: Bool = false
    @State var image: UIImage?
    
    var body: some View {
        ZStack{
            Color.colors.blue2
                .ignoresSafeArea()
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.colors.blue5)
                .padding(28)
            HStack{
                VStack{
                    //Canvas to Paint the Bumba Meu Boi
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
                        Image("paintMask") //just paint inside this area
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
                    .onChange(of: gameController.lines) { oldValue, newValue in
                        //call function to create an image with the paint
                        let renderer = ImageRenderer(content: imageRender(lines: gameController.lines))
                        renderer.scale = UIScreen.main.scale
                        gameController.boiImage = renderer.uiImage
                    }
                    .onAppear(){
                        if gameController.firstPlay{
                            let renderer = ImageRenderer(content: imageRender(lines: gameController.lines))
                            renderer.scale = UIScreen.main.scale
                            gameController.boiImage = renderer.uiImage
                        }
                        gameController.firstPlay = false
                    }
                    
                    Spacer()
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
                    ZStack{
                        Color(.white)
                        Button {
                            showImageReference = true
                        } label: {
                            Image("paintCompleted")
                                .resizable()
                                .scaledToFit()
                        }
                        
                    }
                    .frame(maxWidth: 253, maxHeight: 190)
                    .overlay {
                        Rectangle()
                            .stroke(Color(.blue1), lineWidth: 4)
                    }
                    
                    Spacer()
                    
                    //Pen view and controller
                    VStack(spacing: 0){
                        ForEach(PenColors.allCases, id: \.self){ color in
                            Button {
                                gameController.colorSelected = color
                                gameController.currLine = Line(color: gameController.colorSelected.colorCode, lineWidth: gameController.sizeSelected)
                            } label: {
                                Image(color.imageName)
                            }
                            .padding(.leading, (color == gameController.colorSelected) ? 120 : 200)
                            
                        }
                    }
                    .frame(maxWidth: 253, maxHeight: 300)
                    .frame(maxWidth: 253, maxHeight: 300)
                    .background(Color.white)
                    .border(Color(.blue1), width: 4)
                    .mask {
                        Rectangle()
                            .frame(maxWidth: 253, maxHeight: 300)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 48){
                        //Change Pen Size
                        ForEach(2...4, id: \.self){ size in
                            Button {
                                gameController.sizeSelected = (Double(size * 10))
                                gameController.currLine = Line(color: gameController.colorSelected.colorCode, lineWidth: gameController.sizeSelected)
                            } label: {
                                Circle()
                                    .stroke(Color(gameController.colorSelected.colorStroke), lineWidth: (gameController.sizeSelected == Double(size * 10)) ? 8 : 0)
                                    .fill(gameController.colorSelected.colorCode)
                                    .frame(width: Double(size * 10))
                            }
                        }
                    }
                    Spacer()
                    HStack(spacing: 54){
                        
                        //clean painting button
                        Button {
                            gameController.lines.removeAll()
                        } label: {
                            ZStack{
                                Color(.blue3)
                                HStack(spacing: 16){
                                    Image(systemName: "arrow.trianglehead.counterclockwise.rotate.90")
                                }
                            }
                            .frame(width: 100, height:  100)
                            .clipShape(.rect(cornerRadius: 20))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(.blue2), lineWidth: 4)
                            }
                        }
                        //next minigame
                        Button {
                            soundPlayer.playSound(name: "successSound", type: "mp3")
                            nextViewActivated = true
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
                .padding(.trailing, 58)
            }
            .padding(.top, 76)
            .padding(.bottom, 60)
        }
        .overlay{
            if showPaintIntroduction{
                PaintIntoductionView(showPaintIntroduction: $showPaintIntroduction)
            }
            if showImageReference{
                referenceImage
            }
        }
        .ignoresSafeArea()
        .navigationDestination(isPresented: $nextViewActivated) {
            PathGameView()
                .navigationBarBackButtonHidden(true)
        }
    }
}

//function to render a view and the path into an image to use in the next view
func imageRender(lines: [Line]) -> some View {
    Canvas{ context, size in
        for line in lines {
            var path = Path()
            path.addLines(line.points)
            context.stroke(path,
                           with: .color(line.color),
                           style: StrokeStyle(lineWidth: line.lineWidth, lineCap: .round, lineJoin: .round))
        }
    }
    .frame(width: 795, height: 530)
    .mask(
        Image("paintMask")
            .resizable()
            .aspectRatio(contentMode: .fit)
    )
    .background(
        Image("paintBg")
            .resizable()
            .aspectRatio(contentMode: .fit)
    )
}

//reference paint view
extension PaintGameView{
    private var referenceImage: some View{
        ZStack{
            Color.colors.blue3
                .opacity(0.9)
                .ignoresSafeArea()
            ZStack{
                Color(.white)
                Image("paintCompleted")
                    .resizable()
                    .scaledToFit()
            }
            .frame(maxWidth: 795, maxHeight: 530)
            .overlay {
                Rectangle()
                    .stroke(Color(.blue1), lineWidth: 4)
            }
        }
        .onTapGesture {
            showImageReference = false
        }
    }
}

#Preview {
    PaintGameView()
}
