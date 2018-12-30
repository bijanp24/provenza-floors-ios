//
//  DealerManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class DealerManager : DealerFetcher, SuggestionFetcher {

    var mDealers: [Dealer]?
    
    static var sInstance:DealerManager? = nil
    
    static func getInstance() -> DealerManager? {
        guard sInstance != nil else {
            sInstance = DealerManager()
            return sInstance
        }
        
        return sInstance
    }
    
    func getByZipCode(zipCode: String?) -> [Dealer]? {
        guard let dealers = mDealers, let searchZipCode = zipCode else {
            return nil
        }
        
        var foundDealers = [Dealer]()
        for dealer in dealers {
            if let dealerZipCode = dealer.mZip, dealerZipCode == searchZipCode {
                foundDealers.append(dealer)
            }
        }
        
        return foundDealers
    }
    
    func getAllWithinLocationRange(radius: Double?) -> [Dealer]? {
        return [Dealer]()
    }
    
    func getContainingSubstring(substring: String?) -> [Dealer]? {
        return [Dealer]()
    }
    
    func getWithinCityName(city: String?, radius: Double?) -> [Dealer]? {
        return [Dealer]()
    }
    
    func getWithinStateCode(stateCode: String?) -> [Dealer]? {
        guard let dealers = mDealers, let searchStateCode = stateCode else {
            return nil
        }
        
        var foundDealers = [Dealer]()
        for dealer in dealers {
            if let dealerStateCode = dealer.mState, dealerStateCode == searchStateCode {
                foundDealers.append(dealer)
            }
        }
        
        return foundDealers
    }
    
    func getStateSuggestions(query: String?) -> [SearchSuggestion<State>]? {
        guard let suggestedStates = StateManager.getInstance()?.getAllStatesStartingWith(substring: query) else {
            return nil
        }
        
        var stateSuggestions = [SearchSuggestion<State>]()
        for suggestedState in suggestedStates {
            stateSuggestions.append(SearchSuggestion(data: suggestedState, name: suggestedState.mName, type: SuggestionType.State))
        }
        
        return stateSuggestions
    }
    
    func getDealerSuggestions(query: String?) -> [SearchSuggestion<Dealer>]? {
        guard let dealers = mDealers, let dealerNameQuery = query else {
            return nil
        }
        
        var dealerSuggestions = [SearchSuggestion<Dealer>]()
        for dealer in dealers {
            if let dealerName = dealer.mBusinessName, dealerName.range(of: dealerNameQuery) != nil {
                dealerSuggestions.append(SearchSuggestion(data: dealer, name: dealer.mBusinessName, type: SuggestionType.Dealer))
            }
        }
        
        return dealerSuggestions
    }
    
    func setDealers(dealers: [Dealer]?) {
        mDealers = dealers
        if let unfilteredDealers = mDealers {
            mDealers = unfilteredDealers.filter {
                if let isBlackListed = $0.mIsBlackListed {
                    return isBlackListed == false
                }
                
                return false
            }
        }
    }
    
}
