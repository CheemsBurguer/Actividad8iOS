//
//  ConfirmationView.swift
//  Actividad8
//
//  Created by Alumno on 18/03/26.
//

import SwiftUI

struct ConfirmationView: View {
    var body: some View {
        VStack {
            Text("¡Pedido Confirmado!")
                .font(.largeTitle)
                .padding()
            
            Text("Tu pizza está en camino.")
                .font(.title2)
            
            Spacer()
        }
        .padding()
        .navigationTitle("Confirmación")
    }
}

struct ConfirmationView_Previews: PreviewProvider {
    static var previews: some View {
        ConfirmationView()
    }
}
