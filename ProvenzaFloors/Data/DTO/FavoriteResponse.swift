//
//  FavoriteResponse.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/18/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation

struct FavoriteResponse: Codable {

    var mFavorites: [Product]?

    enum CodingKeys: String, CodingKey {
        case mFavorites = "favorites"
    }
}
