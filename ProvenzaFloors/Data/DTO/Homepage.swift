//
//  Homepage.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/25/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class Homepage {
    
    var mHomePageCellModels: [HomePageCellModel]?
    
    init (jsonMapOptional: [[String: Any]]?) {
        guard let homePageCellArrayMap = jsonMapOptional else {
            Logger.log("Cannot deserialize homepage Json")
            return
        }
        
        mHomePageCellModels = [HomePageCellModel]()
        for homePageCellJson in homePageCellArrayMap {
            mHomePageCellModels?.append(HomePageCellModel(cellData: homePageCellJson))
        }
        
        //let debug = mHomePageCellModels!
        //let second = debug[1]
        //mHomePageCellModels?.append(second)
    }
    
}

class HomepageItem {
    var mFileName: String?
    var mTitle: String?
    var mActionUrl: String?
    
    init(itemData: [String: Any]?){
        guard let data = itemData else {
            Logger.log("Could not unwrap itemData in carousel item.")
            return
        }
        mFileName = data["fileName"] as? String
        mTitle = data["title"] as? String
        mActionUrl = data["actionUrl"] as? String
    }
}
