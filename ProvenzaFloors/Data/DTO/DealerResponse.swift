//
//  DealerResponse.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class DealerResponse {
    
    let DEALERS_JSON_NODE = "dealers"
    
    var mDealers: [Dealer]?
    
    init(jsonMapOptional: [String: Any]?){
        guard let jsonMap = jsonMapOptional else {
            return
        }
        
        let dealerDictionariesOptional = jsonMap[DEALERS_JSON_NODE] as? [[String: Any]]
        guard let dealerDictionaries = dealerDictionariesOptional else {
            return
        }
        
        loadDealerDictionaries(dictionaries: dealerDictionaries)
    }
    
    func loadDealerDictionaries(dictionaries: [[String : Any]]) {
        mDealers = [Dealer]()
        for dictionary in dictionaries {
            let dealer = Dealer(jsonMapOptional: dictionary)
            mDealers?.append(dealer)
        }
    }
    
}
