//
//  SuggestionFetcher.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/28/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

protocol SuggestionFetcher {
    
    func getDealerSuggestions(query: String?) -> [SearchSuggestion<Dealer>]?
    
    func getStateSuggestions(query: String?) -> [SearchSuggestion<State>]?
    
}
