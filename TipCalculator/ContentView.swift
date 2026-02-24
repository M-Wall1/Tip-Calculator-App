//
//  ContentView.swift
//  TipCalculator
//
//  Created by Wallace, Micah on 1/27/26.
//

import SwiftUI
import SwiftData

struct ContentView: View{
    
    @State var billAmount: Double = 0.0
    @State var tipPercentage: Double = 0.0
    @State var numberOfPeople: Double = 1.0
    @State var showResults: Bool = false
    @State var buttonText = "Calculate"
    @State var tipAmount: Double = 0.0
    @State var totalAmount: Double = 0.0
    @State var amountPerPerson: Double = 0.0
    
    func calculateValues(){
        tipAmount = billAmount * (tipPercentage/100)
        totalAmount = billAmount + tipAmount
        amountPerPerson = totalAmount/numberOfPeople
    }
    var body: some View{
        
        
        VStack(alignment: .center){
            Text("Tip Calculator")
                .font(.title)
                .bold()
        }//end of Vstack
        .padding()
        
        VStack (alignment: .center){
            Text("Bill Amount:")
            Text("\(billAmount, format: .currency(code: "USD"))")
                .foregroundColor(.purple)
            Slider(value: $billAmount, in: 0...500, step: 1)
                .tint(.purple)
                .onChange(of: billAmount){
                    calculateValues()
                }
        }//end of Vstack
        .padding()
        
        VStack(alignment: .center){
            Text("Tip Percentage:")
            Text("\(Int(tipPercentage))")
                .foregroundColor(.green)
            Slider(value: $tipPercentage, in: 0...30, step: 1)
                .tint(.green)
                .onChange(of: tipPercentage){
                    calculateValues()
                }
        }//end of Vstack
        .padding()
        
        VStack(alignment: .center){
            Text("Number of People:")
            Text("\(Int(numberOfPeople))")
                .foregroundColor(.orange)
            Slider(value: $numberOfPeople, in: 1...20, step: 1)
                .tint(.orange)
                .onChange(of: numberOfPeople){
                    calculateValues()
                }
        }//end of Vstack
        .padding()
        
        
        
        
        Button(action: {
            if (showResults == false){
                calculateValues()
                showResults = true
                self.buttonText = "Hide Results"
            }
            else{
                calculateValues()
                showResults = false
                self.buttonText = "Calculate"
            }
        }){
            Text(buttonText)
                .foregroundColor(.white)
        }
        .buttonStyle(.bordered)
        .background(showResults ? Color.red : Color.blue)
        .foregroundColor(.white)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding()
        .shadow(radius: 10)
        
        if (showResults){
            VStack(alignment: .center){

                Text("Tip Amount: \(tipAmount, format: .currency(code: "USD"))")
                    
                Text("Total Amount: \(totalAmount, format: .currency(code: "USD"))")
                    
                Text("Amount per Person: \(amountPerPerson, format: .currency(code: "USD"))")
            }
            .padding()
            .background(Color.white)
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray, lineWidth: 1)
            )
            .shadow(radius: 10)
            //need to add a 'shadow' effect
        }
        
        
        
    }
}



func buttonPressed(){
    print("testing 1st press")
}
func buttonUnPressed(){
    print("Testing unpress")
}

#Preview{
    ContentView()
}
