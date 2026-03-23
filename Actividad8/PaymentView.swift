//
//  PaymentView.swift
//  Actividad8
//
//  Created by Alumno on 18/03/26.
//

import SwiftUI

struct PaymentView: View {
    
    @State private var name = ""
    @State private var cardNumber = ""
    @State private var goToConfirmation = false
    
    @EnvironmentObject var cart: CartModel
    
    var body: some View {
        VStack {
            Text("Pago")
                .font(.largeTitle)
                .padding()
            
            TextField("Nombre", text: $name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            TextField("Número de tarjeta", text: $cardNumber)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            Button("Confirmar Pago") {
                
                goToConfirmation = true
                
                
                cart.items.removeAll()
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            
            NavigationLink(
                destination: ConfirmationView(),
                isActive: $goToConfirmation
            ) {
                EmptyView()
            }
            
            Spacer()
        }
        .padding()
    }
}
