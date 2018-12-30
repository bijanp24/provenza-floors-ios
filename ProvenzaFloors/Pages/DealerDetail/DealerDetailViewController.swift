//
//  DealerDetailViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/29/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class DealerDetailViewController : UIViewController {
    
    var mDealer: Dealer?
    
    override func viewDidLoad() {
        self.title = mDealer?.mBusinessName
    }
    
}
