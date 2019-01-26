//
//  Constants.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class Constants {
    
    static let CONFIG_REMOTE_PATH = "Config/config.json"
    
    static let LOCAL_DATA_PATH = "LocalData"
    
    static let DEALERS_ROOT_REMOTE_PATH = "Dealers/"
    static let DEALER_FILE_PREFIX = "Dealers_"
    static let DEALER_LOCAL_DATA_NAME = "dealers"
    
    static let IMAGES_ROOT_REMOTE_PATH = "Images/"
    static let IMAGES_FILE_PREFIX = "Images_"
    static let LOCAL_ZIP_IMAGES_FILE_NAME = "tempZippedImages.zip"
    static let LOCAL_ZIP_HOMEPAGE_IMAGES_FILE_NAME = "tempZippedHomepageImages.zip"
    static let LOCAL_DOCUMENTS_IMAGES_FOLDER = "Images"
    
    static let COLLECTIONS_ROOT_REMOTE_PATH = "Collections/"
    static let COLLECTIONS_FILE_PREFIX = "Collections_"
    static let PRODUCTS_FILE_PREFIX = "Products_"
    static let PRODUCTS_LOCAL_DATA_NAME = "products"
    
    static let HOMEPAGE_ROOT_REMOTE_PATH = "Homepage/"
    static let HOMEPAGE_IMAGES_ROOT_REMOTE_PATH = HOMEPAGE_ROOT_REMOTE_PATH + "Images/"
    static let HOMEPAGE_FILE_PREFIX = "Homepage_"
    static let HOMEPAGE_IMAGES_FILE_PREFIX = "HomepageImages_"
    static let HOMEPAGE_LOCAL_DATA_NAME = "homepage"
    
    static let FAVORITES_LOCAL_DATA_NAME = "favorites"
    
    static let JSON_POSTFIX = ".json"
    static let ZIP_POSTFIX = ".zip"
    static let MAX_JSON_DATA_SIZE:Int64 = 1 * 1024 * 1024
    
}
