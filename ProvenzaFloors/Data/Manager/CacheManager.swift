//
//  CacheManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class CacheManager {
    
    static let KEY_IMAGES_VERSION = "KEY_IMAGES_VERSION"
    static let KEY_DEALERS_VERSION = "KEY_DEALERS_VERSION"
    static let KEY_COLLECTIONS_VERSION = "KEY_COLLECTIONS_VERSION"
    static let KEY_HOMEPAGE_VERSION = "KEY_HOMEPAGE_VERSION"
    static let KEY_HOMEPAGE_IMAGES_VERSION = "KEY_HOMEPAGE_IMAGES_VERSION"
    
    static func getSavedImagesVersion() -> String? {
        let userDefaultsCache = UserDefaults.standard
        return userDefaultsCache.string(forKey: KEY_IMAGES_VERSION)
    }
    
    static func setSavedImagesVersion(version: String?) {
        let userDefaultsCache = UserDefaults.standard
        userDefaultsCache.set(version, forKey: KEY_IMAGES_VERSION)
    }
    
    static func getSavedDealersVersion() -> String? {
        let userDefaultsCache = UserDefaults.standard
        return userDefaultsCache.string(forKey: KEY_DEALERS_VERSION)
    }
    
    static func setSavedDealersVersion(version: String?) {
        let userDefaultsCache = UserDefaults.standard
        userDefaultsCache.set(version, forKey: KEY_DEALERS_VERSION)
    }
    
    static func getSavedCollectionsVersion() -> String? {
        let userDefaultsCache = UserDefaults.standard
        return userDefaultsCache.string(forKey: KEY_COLLECTIONS_VERSION)
    }
    
    static func setSavedCollectionsVersion(version: String?) {
        let userDefaultsCache = UserDefaults.standard
        userDefaultsCache.set(version, forKey: KEY_COLLECTIONS_VERSION)
    }
    
    static func getSavedHomepageVersion() -> String? {
        let userDefaultsCache = UserDefaults.standard
        return userDefaultsCache.string(forKey: KEY_HOMEPAGE_VERSION)
    }
    
    static func setSavedHomepageVersion(version: String?) {
        let userDefaultsCache = UserDefaults.standard
        userDefaultsCache.set(version, forKey: KEY_HOMEPAGE_VERSION)
    }
    
    static func getSavedHomepageImagesVersion() -> String? {
        let userDefaultsCache = UserDefaults.standard
        return userDefaultsCache.string(forKey: KEY_HOMEPAGE_IMAGES_VERSION)
    }
    
    static func setSavedHomepageImagesVersion(version: String?) {
        let userDefaultsCache = UserDefaults.standard
        userDefaultsCache.set(version, forKey: KEY_HOMEPAGE_IMAGES_VERSION)
    }
    
}
