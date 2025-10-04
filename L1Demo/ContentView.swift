import SwiftUI

struct ContentView: View {
   @State var playerCard = "card7"
     @State var cpuCard = "card13"
     @State var playerScore = 0
     @State var cpuScore = 0
    var body: some View {
        
        ZStack {
            // Arka plan
            Image("background-plain")
                .resizable()
                .ignoresSafeArea()
            
            // Ön taraftaki içerik
            VStack {
                Spacer()
                
                Image("logo")
                
                Spacer()
                
                HStack {
                    Spacer()
                    Image(playerCard)
                    Spacer()
                    Image(cpuCard)
                    Spacer()
                }
                
                Spacer()
                
                // Buton görseli ile birlikte
                Button(action: deal) {
                    Image("button") // Buton görseli
                }
                
                Spacer()
                
                HStack {
                    VStack {
                        Text("Player")
                            .font(.headline)
                            .padding(.bottom, 10.0)
                        Text(String(playerScore))
                            .font(.largeTitle)
                    }
                    Spacer()
                    VStack {
                        Text("CPU")
                            .font(.headline)
                            .padding(.bottom, 10.0)
                        Text(String(cpuScore))
                            .font(.largeTitle)
                    }
                }
                
                Spacer()
            }
            .foregroundColor(.white)
            .padding()
        }
    }
    
    func deal() {
      // Randomize the players card
        var playerCardValue = Int.random(in: 2...14)
        playerCard = "card" + String(playerCardValue)
        
        // Randomize the cpu card
        var cpuCardValue = Int.random(in: 2...14)
        cpuCard = "card" + String(cpuCardValue)
        // Update the scores
        if playerCardValue > cpuCardValue {
            playerScore += 1
        }
        else  if cpuCardValue > playerCardValue {
            // add 1 to cpu score
            cpuScore += 1
        }
       
        
    }
}

#Preview {
    ContentView()
}
