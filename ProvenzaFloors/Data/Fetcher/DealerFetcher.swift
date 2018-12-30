//
//  DealerFetcher.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/27/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

protocol DealerFetcher {
    
    func getContainingSubstring(substring: String?) -> [Dealer]?
    
    func getWithinCityName(city: String?, radius: Double?) -> [Dealer]?
    
    func getByZipCode(zipCode: String?) -> [Dealer]?
    
    func getWithinStateCode(stateCode: String?) -> [Dealer]?
    
    func getAllWithinLocationRange(radius: Double?) -> [Dealer]?
    
}
