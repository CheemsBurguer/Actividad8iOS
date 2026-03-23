//
//  PizzaDetailView.swift
//  Actividad8
//
//  Created by Alumno on 18/03/26.
//

import SwiftUI

struct PizzaDetailView: View {
    
    var pizzaName: String
    @EnvironmentObject var cart: CartModel
    
    var body: some View {
        VStack {
            Text(pizzaName)
                .font(.largeTitle)
                .padding()
            
            Button("Añadir al carrito") {
                cart.addItem(pizzaName)
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            Spacer()
        }
        .navigationTitle(pizzaName)
    }
}

struct PizzaDetailView_Previews: PreviewProvider {
    static var previews: some View {
        PizzaDetailView(pizzaName: "Margarita")
    }
}
