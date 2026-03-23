//
//  ContentView.swift
//  Actividad8
//
//  Created by Alumno on 18/03/26.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var cart = CartModel()
    
    var body: some View {
        NavigationView {
            MenuView()
        }
        .environmentObject(cart)
    }
}
