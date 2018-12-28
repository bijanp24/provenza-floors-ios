//
//  DealerViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class DealerViewController : UIViewController {
    
    @IBOutlet weak var mDealerTitleLabel: UILabel!
    
    override func viewDidLoad() {
        if let dealers = DealerManager.getInstance()?.mDealers {
            mDealerTitleLabel.text = "We have \(dealers.count) dealers in our database!"
        }
    }
    
}
