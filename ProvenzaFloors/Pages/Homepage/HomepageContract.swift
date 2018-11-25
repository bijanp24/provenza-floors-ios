//
//  HomepageContract.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/25/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import ImageSlideshow

protocol HomepageView {
    func onSliderImagesLoaded(images: [InputSource]?)
}

protocol HomepageActions {
    func loadHomepage()
}
