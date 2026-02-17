//
//  HomepagePresenter.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/25/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import ImageSlideshow

class HomepagePresenter : HomepageActions {
    
    var mView: HomepageView?
    
    var mImageSources: [InputSource]?
    
    init(view: HomepageView) {
        mView = view
        mImageSources = [InputSource]()
    }

}
