//
//  HomepageManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/25/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class HomepageManager {
    
    var mHomepage: Homepage?
    
    static var sInstance:HomepageManager? = nil
    
    static func getInstance() -> HomepageManager? {
        guard sInstance != nil else {
            sInstance = HomepageManager()
            return sInstance
        }
        
        return sInstance
    }
    
    func setHomepage(homepage: Homepage?) {
        mHomepage = homepage
    }
    
}
