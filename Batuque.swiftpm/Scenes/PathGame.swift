//
//  PathGame.swift
//  Batuque
//
//  Created by Miriam Mendes on 10/02/25.
//

import SpriteKit
import AVFoundation
import SwiftUI


class PathGame: SKScene {
    
    var gameController = GameController.shared
    
    let soundPlayer = SoundPlayer()
    
    let estandarde = SKSpriteNode(imageNamed: "portaEstandarde")
    
    let royalty = SKSpriteNode(imageNamed: "royalty")
    
    var previousLocation: CGPoint?
    var path = CGMutablePath()
    var pathNodes: [SKShapeNode] = []
 
    func addNewPath() {
        let pathNode = SKShapeNode()
        pathNode.strokeColor = UIColor(Color.colors.green2)
        pathNode.lineWidth = 30
        pathNode.lineCap = .round
        pathNode.path = path
        pathNode.zPosition = 4
        
        pathNodes.append(pathNode)
        addChild(pathNode)
    }
    
    var nodesToTouch: [SKNode] = []
    var sketchNode: [SKNode] = []
    var touchedNodes: [SKNode] = []
    
    var dontTouchNodes: [SKNode] = []
    
    var rightDraw: Bool = false
    var drawInsideArea: Bool = true
    
    var pathDone: Bool = false
    
    override func update(_ currentTime: TimeInterval) {
        if gameController.resetPathGame {
            rightDraw = false
            drawInsideArea = true
            pathDone = false
            touchedNodes = []
            pathNodes.removeAll()
            for child in self.children{
                
                if child.name == "sparkTouch"{
                    child.removeFromParent()
                }
            }
            touchedNodes.removeAll()
            gameController.resetPathGame = false
        }
    }
    
    override func didMove(to view: SKView) {
        
        let background = SKSpriteNode(imageNamed: "pathGameBg")
        background.position = CGPoint(x: 0, y: 0)
        background.zPosition = 0
        background.size = self.size
        self.addChild(background)
        
        if let pathToDraw = childNode(withName: "path"){
            let xPosition = pathToDraw.position.x
            let yPosition = pathToDraw.position.y
            
            let nodeWidth = pathToDraw.frame.size.width
            let nodeHeight = pathToDraw.frame.size.height
            
            estandarde.size = CGSize(width: 140, height: 202)
            estandarde.position = CGPoint(x: xPosition - (nodeWidth/2) + 20, y: yPosition + (nodeHeight/2))
            addChild(estandarde)
            
            let estandardeXPosition = estandarde.position.x
            let estandardeYPosition = estandarde.position.y
            
            if let boiBumbaImage = gameController.image{
                let texture = SKTexture(image: boiBumbaImage)
                let boiBumba = SKSpriteNode(texture: texture)
                boiBumba.size = CGSize(width: 141, height: 94)
                boiBumba.position = CGPoint(x: estandardeXPosition - 120, y: estandardeYPosition - 54)
                addChild(boiBumba)
            }
            
            royalty.size = CGSize(width: 200, height: 235)
            royalty.position = CGPoint(x: xPosition + 40 + (nodeWidth/2), y: yPosition - (nodeHeight/2))
            addChild(royalty)
            
        }
        
        self.enumerateChildNodes(withName: "dontTouch") { node, _ in
            self.dontTouchNodes.append(node)
        }
        
        for num in 1...8 {
            if let node = childNode(withName: "nodeToTouch\(num)"){
                nodesToTouch.append(node)
            }
        }
        
        for num in 1...10{
            if let node = childNode(withName: "sketch\(num)"){
                sketchNode.append(node)
            }
        }
        
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        for touch in touches {
            path = CGMutablePath()
            path.move(to: touch.location(in: self))
            addNewPath()
            previousLocation = touch.location(in: self)
        }
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        checkDrawing()

        if pathDone{
            soundPlayer.playSound(name: "successSound", type: "mp3")
            gameController.pathCompleted = true

        }
        else if drawInsideArea{
            print("continue")
        }
        else{
            soundPlayer.playSound(name: "error", type: "mp3")
            for pathNode in pathNodes {
                pathNode.removeFromParent()
            }
            pathNodes.removeAll()
            touchedNodes.removeAll()
            rightDraw = false
            drawInsideArea = true
            pathDone = false
        }
        
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        if !gameController.pathCompleted {
            for touch in touches {
                let location = touch.location(in: self)
                checkTouches(at: location)
                
                if let prevLoc = previousLocation {
                    if touch.location(in: self) == prevLoc {
                        return
                    }
                    let midPoint = CGPoint(x: (prevLoc.x + touch.location(in: self).x) / 2, y: (prevLoc.y + touch.location(in: self).y) / 2)
                    path.addQuadCurve(to: midPoint, control: prevLoc)
                    
                    path.addLine(to: touch.location(in: self))
                    if let pathNode = pathNodes.last {
                        pathNode.path = path
                    }
                    previousLocation = touch.location(in: self)
                }
                
            }
        }
    }
    
    func checkTouches(at location: CGPoint){
        let tappedNode = self.nodes(at: location)
        for node in tappedNode{
            if nodesToTouch.contains(node){
                touchedNodes.append(node)
            }
        }
        if !checkInsideArea(tappedNode){
            drawInsideArea = false
        }
        
    }
    
    func checkDrawing(){
        rightDraw = true
        for node in nodesToTouch{
            if !touchedNodes.contains(node){
                rightDraw = false
            }
        }
        pathDone = rightDraw && drawInsideArea
    }
    
    func checkInsideArea(_ nodes: [SKNode]) -> Bool{
        let hasCommonElement = nodes.contains { node in
            sketchNode.contains(node)
        }
        let hasCommonElementWithDontTouch = !nodes.contains { node in
            dontTouchNodes.contains(node)
        }
        return (hasCommonElement && hasCommonElementWithDontTouch)
    }
    
    
}

