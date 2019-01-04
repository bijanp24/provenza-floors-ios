//
//  DealerContract.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/27/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

protocol DealerView {
    func onDealersLoaded(dealers: [Dealer]?)
    
    func onNoDealersFound()
    
    func onSuggestionsUpdated(suggestions: [AnySuggestion]?)
    
    func onCurrentLocationPermissionDenied()
    
    func onCurrentLocationPermissionAccepted()
    
    func onCurrentLocationLoaded()
}

protocol DealerActions {
    func search(query: String?, radius: String?, type: SearchType?)
    
    func onSearchQueryUpdated(query: String?, type: SearchType?)
    
    func startLocationService()
}
