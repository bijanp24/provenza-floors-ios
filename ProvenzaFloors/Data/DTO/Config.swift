//
//  Config.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class Config {
    
    let DEALERS_JSON_NODE = "dealers"
    let COLLECTIONS_JSON_NODE = "collections"
    let IMAGES_JSON_NODE = "images"
    let HOMEPAGE_JSON_NODE = "homePage"
    let HOMEPAGE_IMAGES_JSON_NODE = "homePageImages"
    
    var mDealerVersion: String?
    var mCollectionsVersion: String?
    var mImagesVersion: String?
    var mHomePageVersion: String?
    var mHomePageImagesVersion: String?
    
    init(jsonMapOptional: [String: Any]?) {
        guard let jsonMap = jsonMapOptional else {
            return
        }
        
        mDealerVersion = jsonMap[DEALERS_JSON_NODE] as? String
        mCollectionsVersion = jsonMap[COLLECTIONS_JSON_NODE] as? String
        mImagesVersion = jsonMap[IMAGES_JSON_NODE] as? String
        mHomePageVersion = jsonMap[HOMEPAGE_JSON_NODE] as? String
        mHomePageImagesVersion = jsonMap[HOMEPAGE_IMAGES_JSON_NODE] as? String
    }
    
}
