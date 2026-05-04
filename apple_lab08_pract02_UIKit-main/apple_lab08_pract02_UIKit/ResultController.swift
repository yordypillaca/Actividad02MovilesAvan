//
//  ResultController.swift
//  apple_lab08_pract02_UIKit
//
//  Created by Tecsup on 4/05/26.
//

import UIKit

class ResultController: UIViewController {
    
    @IBOutlet weak var operationLabel: UILabel!
    @IBOutlet weak var firstNumberLabel: UILabel!
    @IBOutlet weak var secondNumberLabel: UILabel!
    @IBOutlet weak var resultLabel: UILabel!
    
    var operationText: String = ""
    var firstNumber: Double = 0
    var secondNumber: Double = 0
    var result: Double = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Result"
        
        operationLabel.text = operationText
        firstNumberLabel.text = String(firstNumber)
        secondNumberLabel.text = String(secondNumber)
        resultLabel.text = String(result)
    }
    @IBAction func newCalculationButtonTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
