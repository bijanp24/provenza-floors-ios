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
    
    func getHomepageCellsByTitle(title: String?) -> [HomepageItem]? {
        
        var matchedHomepageItems = [HomepageItem]()
        
        guard let cells = mHomepage?.mHomePageCellModels else {
            return nil
        }
        
        for cell in cells {
            guard let itemData = cell.mCellData?["items"] as? [[String: Any]] else {
                Logger.log("Could not unwrap itemData array in Homepage")
                return nil
            }
            
            if cell.mCellData?["title"] as? String == title {
                for data in itemData {
                    matchedHomepageItems.append(HomepageItem(itemData: data))
                }
            }
        }
        
        return matchedHomepageItems
    }
    
}
