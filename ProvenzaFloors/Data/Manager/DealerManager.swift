//
//  DealerManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class DealerManager {

    var mDealers: [Dealer]?
    
    static var sInstance:DealerManager? = nil
    
    static func getInstance() -> DealerManager? {
        guard sInstance != nil else {
            sInstance = DealerManager()
            return sInstance
        }
        
        return sInstance
    }
    
    func setDealers(dealers: [Dealer]?) {
        mDealers = dealers
    }
    
}
