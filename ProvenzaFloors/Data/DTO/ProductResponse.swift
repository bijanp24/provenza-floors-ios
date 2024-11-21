//
//  ProductResponse.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/7/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation

class ProductResponse {

    let PRODUCTS_JSON_NODE = "products"
    
    var mProducts: [Product]?
    
    init(jsonMapOptional: [String: Any]?){
        guard let jsonMap = jsonMapOptional else {
            return
        }
        
        let productDictionariesOptional = jsonMap[PRODUCTS_JSON_NODE] as? [[String: Any]]
        guard let productDictionaries = productDictionariesOptional else {
            return
        }
        
        loadProductDictionaries(dictionaries: productDictionaries)
    }
    
    func loadProductDictionaries(dictionaries: [[String : Any]]) {
        mProducts = [Product]()
        for dictionary in dictionaries {
            let product = Product(jsonMapOptional: dictionary)
            mProducts?.append(product)
        }
    }
    
}


