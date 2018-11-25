//
//  ServerMappingUtil.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class ServerMappingUtil {
    
    static func getDealersServerPath(versionNumber: String) -> String {
        let convertedVersionNumber = versionNumber.replacingOccurrences(of: ".", with: "_")
        let fullDealerFilePath = Constants.DEALERS_ROOT_REMOTE_PATH + Constants.DEALER_FILE_PREFIX + convertedVersionNumber + Constants.JSON_POSTFIX
        return fullDealerFilePath
    }
    
    static func getImagesServerPath(versionNumber: String) -> String {
        let convertedVersionNumber = versionNumber.replacingOccurrences(of: ".", with: "_")
        let fullImagesFilePath = Constants.IMAGES_ROOT_REMOTE_PATH + Constants.IMAGES_FILE_PREFIX + convertedVersionNumber + Constants.ZIP_POSTFIX
        return fullImagesFilePath
    }
    
    static func getCollectionsServerPath(versionNumber: String) -> String {
        let convertedVersionNumber = versionNumber.replacingOccurrences(of: ".", with: "_")
        let fullCollectionsFilePath = Constants.COLLECTIONS_ROOT_REMOTE_PATH + Constants.PRODUCTS_FILE_PREFIX + convertedVersionNumber + Constants.JSON_POSTFIX
        return fullCollectionsFilePath
    }
    
    static func getHomepageServerPath(versionNumber: String) -> String {
        let convertedVersionNumber = versionNumber.replacingOccurrences(of: ".", with: "_")
        let fullHomepageFilePath = Constants.HOMEPAGE_ROOT_REMOTE_PATH + Constants.HOMEPAGE_FILE_PREFIX + convertedVersionNumber + Constants.JSON_POSTFIX
        return fullHomepageFilePath
    }
    
    static func getHomepageImagesServerPath(versionNumber: String) -> String {
        let convertedVersionNumber = versionNumber.replacingOccurrences(of: ".", with: "_")
        let fullHomepageImagesFilePath = Constants.HOMEPAGE_IMAGES_ROOT_REMOTE_PATH + Constants.HOMEPAGE_IMAGES_FILE_PREFIX + convertedVersionNumber + Constants.ZIP_POSTFIX
        return fullHomepageImagesFilePath
    }
    
}
