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
    
    func setProducts(products: [Product]?) {
        mProducts = products
    }
    
}
