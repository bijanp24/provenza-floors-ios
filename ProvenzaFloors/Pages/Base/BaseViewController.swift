//
//  BaseViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/1/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class BaseViewController: UIViewController, Navigatable {
    
    var mLaunchExtras: [String: Any]?
    
    override func viewDidAppear(_ animated: Bool) {
        NavigationManager.getInstance()?.setActiveNavigatable(navigatable: self)
    }
    
    func navigate(navigationTarget: NavigationTarget?) {
        
 
        guard let parentStoryboard = self.storyboard, let targetViewControllerID = navigationTarget?.mTargetViewControllerId else {
            Logger.log("Unable to resolve target ViewController ID.")
            return
        }
        guard let targetViewController = parentStoryboard.instantiateViewController(withIdentifier: targetViewControllerID) as? BaseViewController else {
            Logger.log("Could not find ViewController with ID: \(targetViewControllerID)")
            return
        }
        targetViewController.mLaunchExtras = navigationTarget?.mNavigationExtras
        
        if let isInside = self.isInsideNavigationController(), isInside == true {
            self.getNavigationController()?.pushViewController(targetViewController, animated: true)
        } else {
            self.present(targetViewController, animated: true, completion: nil)
        }
 
    }
    
    func isInsideNavigationController() -> Bool? {
        return false
    }
    
    func getNavigationController() -> UINavigationController? {
        return nil
    }
    
}
