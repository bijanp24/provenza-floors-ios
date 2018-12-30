//
//  DealerPresenter.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/27/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class DealerPresenter : DealerActions {
    
    var mView: DealerView?
    var mDealerFetcher: DealerFetcher?
    var mSuggestionFetcher: SuggestionFetcher?
    
    init(view: DealerView, dealerFetcher: DealerFetcher?, suggestionFetcher: SuggestionFetcher?) {
        mView = view
        mDealerFetcher = dealerFetcher
        mSuggestionFetcher = suggestionFetcher
    }
    
    func search(query: String?, radius: String?, type: SearchType?) {
        guard let searchType = type else {
            Logger.log("Search type is nil. Cannot execute dealer search")
            return
        }
        
        switch (searchType) {
            case .State:
                searchByState(query: query)
                break
            case .DealerName:
                searchByDealerName(query: query)
                break
            case .City:
                searchByCity(query: query, radius: radius)
                break
            case .ZipCode:
                searchByZipCode(query: query, radius: radius)
                break
            case .CurrentLocation:
                searchByCurrentLocation(radius: radius)
                break
        }
    }
    
    func onSearchQueryUpdated(query: String?, type: SearchType?) {
        guard let searchType = type else {
            Logger.log("Search type is nil. Cannot support auto suggest")
            return
        }
        
        switch (searchType) {
            case .State:
                autoSuggestStateName(state: query)
                break
            case .DealerName:
                autoSuggestDealerName(dealerName: query)
                break
            
            default:
                Logger.log("Auto suggest does not support search type \(searchType)")
                break
        }
    }
    
    func autoSuggestStateName(state:String?) {
        let stateSuggestions = mSuggestionFetcher?.getStateSuggestions(query: state)
        mView?.onSuggestionsUpdated(suggestions: stateSuggestions)
    }
    
    func autoSuggestDealerName(dealerName: String?) {
        let dealerSuggestions = mSuggestionFetcher?.getDealerSuggestions(query: dealerName)
        mView?.onSuggestionsUpdated(suggestions: dealerSuggestions)
    }
    
    func searchByState(query: String?) {
        guard let foundDealers = mDealerFetcher?.getWithinStateCode(stateCode: query), foundDealers.count > 0 else {
            mView?.onNoDealersFound()
            return
        }
        
        mView?.onDealersLoaded(dealers: foundDealers)
    }
    
    func searchByDealerName(query: String?) {
        
    }
    
    func searchByCity(query: String?, radius: String?) {
        
    }
    
    func searchByZipCode(query: String?, radius: String?) {
        
    }
    
    func searchByCurrentLocation(radius: String?) {
        //TODO where do we get current location?
    }

}
