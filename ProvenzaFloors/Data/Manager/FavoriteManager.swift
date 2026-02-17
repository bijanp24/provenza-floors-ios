//
//  FavoriteManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/18/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation

class FavoriteManager {
    
    var mFavorites: [Product]?
    var mFavoritesRepository: FavoriteRepository?
    
    static var sInstance:FavoriteManager? = nil
    
    static func getInstance() -> FavoriteManager? {
        guard sInstance != nil else {
            sInstance = FavoriteManager()
            return sInstance
        }
        
        return sInstance
    }
    
    init() {
        mFavoritesRepository = FavoriteRepository()
    }
    
    func saveFavoritesToLocalData() {
        guard let favorites = mFavorites else {
            return
        }
        let response = FavoriteResponse(mFavorites: favorites)
        do {
            let jsonData = try JSONEncoder().encode(response)
            mFavoritesRepository?.saveFavoriteDataToJsonFile(data: jsonData, onResult: { _ in })
        } catch {
            Logger.log("Failed to encode favorites: \(error)")
        }
    }
    
    func setFavorites(products: [Product]?) {
        mFavorites = products
    }
    
    func isFavorited(product: Product?) -> Bool? {
        guard let favorites = mFavorites else {
            return nil
        }
        for favorite in favorites {
            if favorite.mID == product?.mID {
                return true
            }
        }
        return false
    }
    
    func addFavorite(product: Product?) {
        guard let favoriteToAdd = product else {
            return
        }
        if let favorites = mFavorites {
            mFavorites?.append(favoriteToAdd)
        } else {
            mFavorites = [Product]()
            mFavorites?.append(favoriteToAdd)
        }
    }
    
    func removeFavorite(product: Product?) {
        guard let favorites = mFavorites else {
            return
        }
        if let index = favorites.firstIndex(where: {$0.mID == product?.mID}) {
            mFavorites?.remove(at: index)
        }
    }
    
}
