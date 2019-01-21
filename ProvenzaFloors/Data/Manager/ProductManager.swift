//
//  ProductManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/7/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation

class ProductManager {
    
    var mProducts: [Product]?
    
    static var sInstance:ProductManager? = nil
    
    static func getInstance() -> ProductManager? {
        guard sInstance != nil else {
            sInstance = ProductManager()
            return sInstance
        }
        
        return sInstance
    }
    
    func getProductsByCollectionName(collectionName: String?) -> [Product]? {
        guard let products = mProducts else {
            return nil
        }
        
        var matchedProducts = [Product]()
        
        for product in products {
            if (product.mCollection == collectionName) {
                matchedProducts.append(product)
            }
        }
        
        return matchedProducts
    }
    
    func getProductBySKU(sku: String?) -> Product? {
        guard let products = mProducts else {
            return nil
        }
        for product in products {
            if (product.mSKU == sku) {
                return product
            }
        }
        return nil
    }
    
    func getProductsByFlooringType(flooringType: String?) -> [Product]? {
        guard let products = mProducts else {
            return nil
        }
        var matchedProducts = [Product]()
        for product in products {
            if (product.mFlooringType == flooringType) {
                matchedProducts.append(product)
            }
        }
        return matchedProducts
    }
    
    func setProducts(products: [Product]?) {
        mProducts = products
    }
    
}
