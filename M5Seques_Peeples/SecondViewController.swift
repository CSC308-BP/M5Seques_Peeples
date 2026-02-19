//
//  SecondViewController.swift
//  M5Seques_Peeples
//
//  Created by Brayden Peeples on 2/19/26.
//

import UIKit

class SecondViewController: UIViewController {

    @IBOutlet weak var secondTitle: UILabel!
    @IBOutlet weak var secondName: UILabel!
    @IBOutlet weak var unwind: UIButton!
    @IBOutlet weak var showImage: UIButton!
    @IBOutlet weak var image: UIImageView!
    
    var recievedName: String? = "Second Page"
    var recievedTitle: String? = "Unknown"
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        secondTitle.text = recievedTitle
        secondName.text = recievedName
        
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
