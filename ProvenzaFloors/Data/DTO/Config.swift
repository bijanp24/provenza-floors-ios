//
//  Config.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class Config: Codable {

    var mDealerVersion: String?
    var mCollectionsVersion: String?
    var mImagesVersion: String?
    var mHomePageVersion: String?
    var mHomePageImagesVersion: String?

    enum CodingKeys: String, CodingKey {
        case mDealerVersion = "dealers"
        case mCollectionsVersion = "collections"
        case mImagesVersion = "images"
        case mHomePageVersion = "homePage"
        case mHomePageImagesVersion = "homePageImages"
    }
}
