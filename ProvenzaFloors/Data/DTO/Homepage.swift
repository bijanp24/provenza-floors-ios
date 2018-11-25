//
//  Homepage.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/25/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class Homepage {
    
    let IMAGES_JSON_NODE = "images"
    
    var mImages: [String]?
    
    init(jsonMapOptional: [String: Any]?){
        
        guard let jsonMap = jsonMapOptional else {
            return
        }
        
        mImages = jsonMap[IMAGES_JSON_NODE] as? [String]
        
    }
    
    
}
