//
//  SplashViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class SplashViewController : UIViewController, SplashView {
    
    var mPresenter: SplashActions?
    
    override func viewDidLoad() {
        mPresenter = SplashPresenter(view: self)
        mPresenter?.initData()
    }
    
    func onDataLoaded() {
        Logger.log("onDataLoaded")
        self.performSegue(withIdentifier: "showHomeController", sender: self)
    }
    
    func onDataLoadError() {
        
    }
    
    func onDataLoadProgressUpdated(progress: Double) {
        
    }
    
}
