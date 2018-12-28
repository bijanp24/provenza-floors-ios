//
//  HomepageViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/25/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit
import ImageSlideshow

class HomepageViewController : UIViewController, HomepageView {
    
    @IBOutlet weak var mSlider: ImageSlideshow!
    
    var mPresenter: HomepageActions?
    
    override func viewDidLoad() {
        initPresenter()
        initSlider()
        
        if let dealers = DealerManager.getInstance()?.mDealers {
            Logger.log("Dealer manager has \(dealers.count) dealers loaded")
        }
    }
    
    func initPresenter() {
        mPresenter = HomepagePresenter(view: self)
    }
    
    func initSlider() {
        mSlider.slideshowInterval = 5.0
        mPresenter?.loadHomepage()
    }
    
    func onSliderImagesLoaded(images: [InputSource]?) {
        guard let sliderImages = images else {
            Logger.log("Unable to unwrap slider image sources")
            return
        }
        
        mSlider.setImageInputs(sliderImages)
    }
    
}
