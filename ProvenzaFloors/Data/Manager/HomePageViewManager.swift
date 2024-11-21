//
//  HomePageViewManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/30/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class HomePageViewManager {
    
    static var sInstance: HomePageViewManager? = nil
    
    static func getInstance() -> HomePageViewManager? {
        guard sInstance != nil else {
            sInstance = HomePageViewManager()
            return sInstance
        }
        
        return sInstance
    }
    
    func registerHomePageCells(homePageView: UITableView?) {
        if let homePageCellModels = HomepageManager.getInstance()?.mHomepage?.mHomePageCellModels {
            for cellModel in homePageCellModels {
                HomePageCellFactory.registerHomePageCell(homePageView: homePageView, cellType: cellModel.getCellType())
            }
        }
    }
    
    
}
