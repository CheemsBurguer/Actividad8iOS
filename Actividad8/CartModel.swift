//
//  CartModel.swift
//  Actividad8
//
//  Created by Alumno on 18/03/26.
//

import SwiftUI

class CartModel: ObservableObject {
    @Published var items: [String] = []
    
    func addItem(_ item: String) {
        items.append(item)
    }
}
