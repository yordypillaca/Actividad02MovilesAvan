//
//  ViewController.swift
//  apple_lab08_pract02_UIKit
//
//  Created by Jaime Gomez on 4/5/25.
//

import UIKit

class TeacherController: UIViewController,UITableViewDelegate,UITableViewDataSource {
    var listaProfesores = [
        Profesor(nombre: "Jaime Gomez", cargo: "Coordinador de Software"),
        Profesor(nombre: "Jaime Farfan", cargo: "Docente de Software TC"),
        Profesor(nombre: "Juan León", cargo: "Docente de Software TC"),
        Profesor(nombre: "Silvia Montoya", cargo: "Docente de Software TC"),
        Profesor(nombre: "Theobaldo Diaz", cargo: "Docente de Software TC"),
        Profesor(nombre: "Elliot Garamendi", cargo: "Docente de Software TC"),
        Profesor(nombre: "Edwin Huerto", cargo: "Docente de Redes TC")
    ]
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaProfesores.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

            // crear un objeto para que se muestre en la celda
            let cell = tableView.dequeueReusableCell(withIdentifier: "celda")!
            
            cell.textLabel?.text = listaProfesores[indexPath.row].nombre
            cell.detailTextLabel?.text = String(listaProfesores[indexPath.row].cargo)
            
            return cell
        }
    

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Teacher List"
    }


}

