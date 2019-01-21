//
//  FavoriteResponse.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/18/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation

class FavoriteResponse {
    
    let FAVORITES_JSON_NODE = "favorites"
    
    var mFavorites: [Product]?
    
    init(jsonMapOptional: [String: Any]?){
        guard let jsonMap = jsonMapOptional else {
            return
        }
        
        let favoriteDictionariesOptional = jsonMap[FAVORITES_JSON_NODE] as? [[String: Any]]
        guard let favoriteDictionaries = favoriteDictionariesOptional else {
            return
        }
        
        loadFavoriteDictionaries(dictionaries: favoriteDictionaries)
    }
    
    func loadFavoriteDictionaries(dictionaries: [[String : Any]]) {
        mFavorites = [Product]()
        for dictionary in dictionaries {
            let product = Product(jsonMapOptional: dictionary)
            mFavorites?.append(product)
        }
    }
    
}
