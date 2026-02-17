//
//  DealerResponse.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

struct DealerResponse: Codable {

    var mDealers: [Dealer]?

    enum CodingKeys: String, CodingKey {
        case mDealers = "dealers"
    }
}
