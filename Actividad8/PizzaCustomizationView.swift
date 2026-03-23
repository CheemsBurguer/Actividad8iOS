//
//  PizzaCustomizationView.swift
//  Actividad8
//
//  Created by Alumno on 18/03/26.
//

import SwiftUI

struct PizzaCustomizationView: View {
    
    @State private var selectedToppings = false
    @EnvironmentObject var cart: CartModel
    
    var body: some View {
        VStack {
            Text("Personaliza tu pizza")
                .font(.largeTitle)
                .padding()
            
            Toggle("Ingredientes extra", isOn: $selectedToppings)
                .padding()
            
            Button("Añadir al carrito") {
                let pizza = selectedToppings ? "Pizza personalizada con extras" : "Pizza personalizada"
                cart.addItem(pizza)
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            Spacer()
        }
        .navigationTitle("Personalizar")
    }
}

struct PizzaCustomizationView_Previews: PreviewProvider {
    static var previews: some View {
        PizzaCustomizationView()
    }
}
