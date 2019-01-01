//
//  HomePageCellFactory.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/30/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class HomePageCellFactory {
    
    static func registerHomePageCell(homePageView: UITableView?, cellType: String?) {
        if let cellClass = getClassByCellType(cellType: cellType), let homePageCellType = cellType {
            homePageView?.register(cellClass, forCellReuseIdentifier: homePageCellType)
        }
    }
    
    static func getClassByCellType(cellType: String?) -> AnyClass? {
        guard let type = cellType else {
            return nil
        }
        
        if (type == "Slider") {
            return SliderHomePageCell.self
        } else if (type == "Carousel") {
            return CarouselHomePageCell.self
        }
        
        return nil
    }
    
    
}
