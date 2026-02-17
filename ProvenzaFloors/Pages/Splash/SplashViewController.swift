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
    
    var mLogo: UIImageView?
    var mProgressBar: UIProgressView?
    var mSpinner: UIActivityIndicatorView?
    var mDescriptionLabel: UILabel?
    
    override func viewDidLoad() {
        mPresenter = SplashPresenter(view: self)
        self.view.backgroundColor = UIColor(red: 236/255, green: 22/255, blue: 65/255, alpha: 1.0)
        initProgressBar()
        initDescriptionLabel()
        //initSpinner()
        initLogo()
        mPresenter?.initData()
    }
    
    func initSpinner() {
        
        mSpinner = UIActivityIndicatorView(style: UIActivityIndicatorView.Style.gray)
        mSpinner?.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(mSpinner!)
        
        let spinnerCenterXConstraint = NSLayoutConstraint(item: mSpinner!, attribute: .centerX, relatedBy: .equal, toItem: self.view, attribute: .centerX, multiplier: 1, constant: 0)
        let spinnerCenterYConstraint = NSLayoutConstraint(item: mSpinner!, attribute: .centerY, relatedBy: .equal, toItem: self.view, attribute: .centerY, multiplier: 1, constant: 0)
        
        self.view.addConstraints([spinnerCenterXConstraint, spinnerCenterYConstraint])
        
        mSpinner?.startAnimating()
        
    }
    
    func initProgressBar() {
        
        mProgressBar = UIProgressView(progressViewStyle: .bar)
        mProgressBar?.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(mProgressBar!)
        
        let progressCenterXConstraint = NSLayoutConstraint(item: mProgressBar!, attribute: .centerX, relatedBy: .equal, toItem: self.view, attribute: .centerX, multiplier: 1, constant: 0)
        let progressCenterYConstraint = NSLayoutConstraint(item: mProgressBar!, attribute: .centerY, relatedBy: .equal, toItem: self.view, attribute: .centerY, multiplier: 1, constant: 0)
        let progressWidthConstraint = NSLayoutConstraint(item: mProgressBar!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 200)
        let progressHeightConstrant = NSLayoutConstraint(item: mProgressBar!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 16)
        
        self.view.addConstraints([progressCenterXConstraint, progressCenterYConstraint, progressWidthConstraint, progressHeightConstrant])
        
        mProgressBar?.trackTintColor = UIColor(red: 236/255, green: 22/255, blue: 65/255, alpha: 1.0)
        mProgressBar?.tintColor = UIColor(red: 229/255, green: 0/255, blue: 173/255, alpha: 1.0)
        mProgressBar?.setProgress(0.0, animated: true)
        
    }
    
    func initLogo() {
        
        mLogo = UIImageView()
        mLogo?.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(mLogo!)
        
        let logoBottomConstraint = NSLayoutConstraint(item: mLogo!, attribute: .bottom, relatedBy: .equal, toItem: mProgressBar!, attribute: .top, multiplier: 1, constant: -48)
        let logoCenterXConstraint = NSLayoutConstraint(item: mLogo!, attribute: .centerX, relatedBy: .equal, toItem: self.view, attribute: .centerX, multiplier: 1, constant: 0)
        
        self.view.addConstraints([logoBottomConstraint, logoCenterXConstraint])
        
        mLogo?.image = UIImage(named: "splash-logo_300x120")
    }
    
    func onDataErrorNeedToBlockUser() {
        Logger.log("onDataErrorNeedToBlockUser")
        AlertUtil.showRetryAlert(parent: self, title: "Network Issue", message: "It seems you are having network issues. Please check your network connection and try again.") {
            self.mPresenter?.initData()
        }
    }
    
    func initDescriptionLabel() {
        
        mDescriptionLabel = UILabel()
        mDescriptionLabel?.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(mDescriptionLabel!)
        
        let descriptionTopConstraint = NSLayoutConstraint(item: mDescriptionLabel!, attribute: .top, relatedBy: .equal, toItem: mProgressBar!, attribute: .bottom, multiplier: 1, constant: 24)
        let descriptionCenterConstraint = NSLayoutConstraint(item: mDescriptionLabel!, attribute: .centerX, relatedBy: .equal, toItem: self.view, attribute: .centerX, multiplier: 1, constant: 0)
        
        
        self.view.addConstraints([descriptionTopConstraint, descriptionCenterConstraint])
        mDescriptionLabel?.textColor = UIColor.white
        mDescriptionLabel?.font = UIFont.systemFont(ofSize: 10, weight: .regular)
        
    }
    
    func onDataLoaded() {
        Logger.log("onDataLoaded")
        DebugUtil.printImagesDirectory()
        self.performSegue(withIdentifier: "showHomeController", sender: self)
    }
    
    func renderLoadError(error: String) {
        Logger.log("Load error \(error)")
        //mDescriptionLabel.text = error
    }
    
    func renderProgressValue(value: Double) {
        //TODO
        Logger.log("progress value \(value)")
        
        if (value.isNaN) {
            return
        }
        
        let progress = Float(value) / 100
        guard let currentProgress = mProgressBar?.progress else {
            return
        }
        
        if (progress < currentProgress) {
            mProgressBar?.setProgress(progress, animated: false)
        } else {
            mProgressBar?.setProgress(progress, animated: true)
        }
        
    }
    
    func renderProgressDescription(description: String) {
        Logger.log("progress description \(description)")
        mDescriptionLabel?.text = description
    }
    
}
