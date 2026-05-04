//
//  Profesor.swift
//  apple_lab08_pract02_UIKit
//
//  Created by Tecsup on 4/05/26.
//

import UIKit

class Profesor: NSObject {
    var nombre: String=""
    var cargo: String=""
    init(nombre:String,cargo:String){
        self.nombre = nombre
        self.cargo = cargo
    }
}
