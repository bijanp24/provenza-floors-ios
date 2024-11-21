//
//  ImageCache.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/30/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class ImageCache {
    
    var mCache: [String: Data]
    
    static var sInstance:ImageCache? = nil
    
    static func getInstance() -> ImageCache? {
        guard sInstance != nil else {
            sInstance = ImageCache()
            return sInstance
        }
        
        return sInstance
    }
    
    init() {
        mCache = [String: Data]()
    }
    
    func cacheImageData(key: String?, data: Data?) {
        if let cacheKey = key, let cacheData = data {
            mCache[cacheKey] = cacheData
        }
    }
    
    func getCachedImage(key: String?) -> Data? {
        if let imageKey = key {
            return mCache[imageKey]
        }
        
        return nil
    }
    
    
    
    
}
