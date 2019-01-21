//
//  ImageViewUtil.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/20/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class ImageViewUtil {
    
    var mSliderImageAspectRatio : CGFloat = 1.77
    
    static func getSliderHeight() -> CGFloat {
        let bounds = UIScreen.main.bounds
        let width = bounds.size.width
        
        let height = width / 1.77
        return height
    }
    
}
