
//  ContentView.swift
//  MathTutorApp
//  Created by RIVERA ANTOINNETTE on 1/27/26.


import SwiftUI
import AVFAudio

struct ContentView: View {
    
    @State private var firstNumber = 0
    @State private var secondNumber = 0
    @State private var answer = ""
    
    @State private var message = ""
    
    @State private var audioPlayer: AVAudioPlayer!
    
    private let emojis = ["🍕", "🍎", "🍏", "🐵", "👽", "🧠", "🧜🏽‍♀️", "🧙🏿‍♂️", "🥷", "🐶", "🐹", "🐣", "🦄", "🐝", "🦉", "🦋", "🦖", "🐙", "🦞", "🐟", "🦔", "🐲", "🌻", "🌍", "🌈", "🍔", "🌮", "🍦", "🍩", "🍪"]
    @State private var fnumberemoji = ""
    @State private var snumberemoji = ""
    
    @FocusState private var isFocused: Bool
    
    @State private var buttonIsDisabled = false
    @State private var textFieldIsDisabled = false
    
    var body: some View {
        
        VStack {
            
            Group{
                Text(fnumberemoji)
                Text("+")
                Text(snumberemoji)
            }
            .font(Font.system(size: 80))
            .multilineTextAlignment(.center)
            .minimumScaleFactor(0.5)
            .animation(.default, value: message)
            
            Spacer()
            
            Text("\(firstNumber) + \(secondNumber) = ")
                .font(.largeTitle)
                .animation(.default, value: message)
            
            TextField("", text: $answer)
                .font(.largeTitle)
                .frame(width: 60)
                .textFieldStyle(.roundedBorder)
                .overlay {
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(.gray, lineWidth: 2)
                }
                .multilineTextAlignment(.center)
                .keyboardType(.numberPad)
                .focused($isFocused)
                .disabled(textFieldIsDisabled)
            
            
            Button("Guess"){
                isFocused = false
                guard let answerValue = Int(answer) else {
                    return
                }
                if answerValue == firstNumber + secondNumber {
                    playSound(soundName: "correct")
                    message = "Correct"
                }else{
                    playSound(soundName: "wrong")
                    message = "Incorrect, the correct answer is \(firstNumber+secondNumber)"
                }
                textFieldIsDisabled = true
                buttonIsDisabled = true
            }
            .buttonStyle(.borderedProminent)
            .disabled(answer.isEmpty || buttonIsDisabled)
            
            Spacer()
            
            Text(message)
                .font(.largeTitle)
                .fontWeight(.black)
                .multilineTextAlignment(.center)
                .foregroundStyle(message == "Correct" ? .green : .red)
                .animation(.default, value: message)
            if message != "" {
                Button("Play Again?"){
                    
                    message = ""
                    answer = ""
                    
                    textFieldIsDisabled = false
                    buttonIsDisabled = false
                    
                    generateEquation()
                }
            }
            
        }
        
        .padding()
        .onAppear{
            generateEquation()
    }
    }
    
    func playSound(soundName:String){
        guard let soundFile = NSDataAsset(name: soundName) else{
            print("EEROR: Could not read file named \(soundName)")
            return
        }
        do {
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer.play()
        } catch {
            print("EEROR: \(error.localizedDescription) creating audioPlayer")
        }
    }
    func generateEquation(){
        
        firstNumber = Int.random(in: 1...10)
        secondNumber = Int.random(in: 1...10)
        
        fnumberemoji = String( repeating: emojis.randomElement()!, count: firstNumber)
        snumberemoji = String(repeating: emojis.randomElement()!, count: secondNumber)
        
    }
}

#Preview {
    ContentView()
}
