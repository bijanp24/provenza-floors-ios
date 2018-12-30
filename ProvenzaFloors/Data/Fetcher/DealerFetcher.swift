//
//  DealerFetcher.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/27/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

protocol DealerFetcher {
    
    func getByGeocodedQuery(geocodeQuery: String?, radius: Double?, onResult: @escaping(DataResult<[Dealer]>) -> Void)
    
    func getWithinStateCode(stateCode: String?) -> [Dealer]?
    
    func getAllWithinLocationRange(radius: Double?) -> [Dealer]?
    
}
