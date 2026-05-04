//
//  CalculatorControllerViewController.swift
//  apple_lab08_pract02_UIKit
//
//  Created by Jaime Gomez on 4/5/25.
//

import UIKit

class CalculatorController: UIViewController {

    @IBOutlet weak var firstNumberTextField: UITextField!
    @IBOutlet weak var secondNumberTextField: UITextField!
    @IBOutlet weak var operationSegmentedControl: UISegmentedControl!
    
    var result: Double = 0
    var firstNumber: Double = 0
    var secondNumber: Double = 0
    var operationText: String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Calculator"
    }
    
    @IBAction func calculateButtonTapped(_ sender: Any) {
        firstNumber = Double(firstNumberTextField.text ?? "") ?? 0
        secondNumber = Double(secondNumberTextField.text ?? "") ?? 0
        
        if operationSegmentedControl.selectedSegmentIndex == 0 {
            result = firstNumber + secondNumber
            operationText = "Addition (+)"
        } else if operationSegmentedControl.selectedSegmentIndex == 1 {
            result = firstNumber - secondNumber
            operationText = "Subtraction (-)"
        } else {
            result = firstNumber * secondNumber
            operationText = "Multiplication (×)"
        }
        performSegue(withIdentifier: "showResult", sender: self)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showResult" {
            let destination = segue.destination as! ResultController
            destination.firstNumber = firstNumber
            destination.secondNumber = secondNumber
            destination.result = result
            destination.operationText = operationText
        }
    }
}
