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
