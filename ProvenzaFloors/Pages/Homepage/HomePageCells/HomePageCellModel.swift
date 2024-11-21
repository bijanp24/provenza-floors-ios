//
//  HomePageCellModel.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/30/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class HomePageCellModel {
    
    var mCellData: [String: Any]?
    
    init(cellData: [String: Any]?) {
        mCellData = cellData
    }
    
    func getCellType() -> String? {
        guard let cellData = mCellData, let cellType = cellData["type"] as? String else {
            return nil
        }
        
        return cellType
    }
    
}
