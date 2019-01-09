//
//  SplashViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class SplashViewController : BaseViewController, SplashView {
    
    var mPresenter: SplashActions?
    
    @IBOutlet weak var mDescriptionLabel: UILabel!
    
    override func viewDidLoad() {
        mPresenter = SplashPresenter(view: self)
        mPresenter?.initData()
    }
    
    func onDataLoaded() {
        Logger.log("onDataLoaded")
        DebugUtil.printImagesDirectory()
        self.performSegue(withIdentifier: "showHomeController", sender: self)
    }
    
    func renderLoadError(error: String) {
        Logger.log("Load error \(error)")
        mDescriptionLabel.text = error
    }
    
    func renderProgressValue(value: Double) {
        //TODO
        Logger.log("progress value \(value)")
    }
    
    func renderProgressDescription(description: String) {
        Logger.log("progress description \(description)")
        mDescriptionLabel.text = description
    }
    
}
