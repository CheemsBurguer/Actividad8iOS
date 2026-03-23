//
//  CartView.swift
//  Actividad8
//
//  Created by Alumno on 18/03/26.
//

import SwiftUI

struct CartView: View {
    
    @EnvironmentObject var cart: CartModel
    
    var body: some View {
        VStack {
            List(cart.items, id: \.self) { item in
                Text(item)
            }
            
            NavigationLink("Proceder al Pago", destination: PaymentView())
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(10)
            
            Spacer()
        }
        .navigationTitle("Mi Carrito")
    }
}

struct CartView_Previews: PreviewProvider {
    static var previews: some View {
        CartView()
    }
}
