//
//  FirstViewController.swift
//  M5Seques_Peeples
//
//  Created by Brayden Peeples on 2/19/26.
//

import UIKit

class FirstViewController: UIViewController {

    @IBOutlet weak var nameField: UITextField!
    @IBOutlet weak var label: UILabel!
    @IBAction func actionTriggered(_ sender: Any) {
        label.text = "Action Segue Triggered"
        // Alert
        guard let name = nameField.text, !name.isEmpty else {
            let alert = UIAlertController(title: "Hold On!", message: "Please enter your name.", preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .default)
            alert.addAction(action)
            present(alert, animated: true)
            return
        }
    }
    @IBAction func manualSegue(_ sender: Any) {
        label.text = "Manual Segue Triggered"
        performSegue(withIdentifier: "manualSegue", sender: self)
        // Alert
        guard let name = nameField.text, !name.isEmpty else {
            let alert = UIAlertController(title: "Hold On!", message: "Please enter your name.", preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .default)
            alert.addAction(action)
            present(alert, animated: true)
            return
        }
    }
    @IBAction func progNav(_ sender: Any) {
        label.text = "Programmatic Triggered"
        // Alert
        guard let name = nameField.text, !name.isEmpty else {
            let alert = UIAlertController(title: "Hold On!", message: "Please enter your name.", preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .default)
            alert.addAction(action)
            present(alert, animated: true)
            return
        }
        let sb = storyboard ?? UIStoryboard(name: "Main", bundle: nil)
        guard let vc = sb.instantiateViewController(withIdentifier: "secondViewController") as? SecondViewController else {
            return
        }
        vc.recievedTitle = "Programmatic"
        vc.recievedName = name
        present(vc, animated: true)
        
    }
    
    @IBAction func unwindToFirstViewController(segue: UIStoryboardSegue) {
        label.text = "Unwind Triggered"
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let dest = segue.destination as? SecondViewController {
            if let id = segue.identifier {
                dest.recievedTitle = id
            }
            else {
                dest.recievedTitle = "No ID"
            }
            if let name = nameField.text {
                dest.recievedName = name
            }
            else {
                dest.recievedName = "No Name"
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        nameField.layer.cornerRadius = 12
        nameField.clipsToBounds = true
        nameField.layer.borderWidth = 1
        //nameField.layer.borderColor = UIColor.red.cgColor
        
        label.layer.cornerRadius = 12
        label.clipsToBounds = true
        label.layer.borderWidth = 1
        
        // Do any additional setup after loading the view.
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
