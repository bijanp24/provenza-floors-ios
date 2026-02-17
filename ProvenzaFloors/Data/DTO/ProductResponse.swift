//
//  ProductResponse.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/7/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation

struct ProductResponse: Codable {

    var mProducts: [Product]?

    enum CodingKeys: String, CodingKey {
        case mProducts = "products"
    }
}
