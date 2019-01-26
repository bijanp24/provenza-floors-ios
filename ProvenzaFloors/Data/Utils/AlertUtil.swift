//
//  AlertUtil.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/28/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class AlertUtil {
    
    static func showBasicAlert(parent: UIViewController, title:String?, message:String?) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Ok", style: .default, handler: nil))
        parent.present(alert, animated: true, completion: nil)
    }
    
    static func showRetryAlert(parent: UIViewController, title:String?, message:String?, onRetry: @escaping() -> Void) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Ok", style: .default, handler: { (action) in
            onRetry()
        }))
        parent.present(alert, animated: true, completion: nil)
    }
    
}
