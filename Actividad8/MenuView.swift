//
//  MenuView.swift
//  Actividad8
//
//  Created by Alumno on 18/03/26.
//

import SwiftUI

struct MenuView: View {
    
    let pizzas = ["Margarita", "Pepperoni", "Vegetariana", "Hawaiana", "Personalizar pizza"]

    var body: some View {
        List(pizzas, id: \.self) { pizza in
            NavigationLink(destination: destinationView(for: pizza)) {
                Text(pizza)
                    .font(.title)
            }
        }
        .navigationTitle("Menú de Pizzas")
        .toolbar {
            NavigationLink(destination: CartView()) {
                Image(systemName: "cart")
            }
        }
    }
    
    @ViewBuilder
    func destinationView(for pizza: String) -> some View {
        if pizza == "Personalizar pizza" {
            PizzaCustomizationView()
        } else {
            PizzaDetailView(pizzaName: pizza)
        }
    }
}

struct MenuView_Previews: PreviewProvider {
    static var previews: some View {
        MenuView()
    }
}
