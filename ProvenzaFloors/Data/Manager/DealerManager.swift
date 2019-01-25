//
//  DealerManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import CoreLocation

class DealerManager : DealerFetcher, SuggestionFetcher {

    var mDealers: [Dealer]?
    
    static var sInstance:DealerManager? = nil
    
    let METERS_TO_MILES_CONSTANT = 0.000621371
    
    static func getInstance() -> DealerManager? {
        guard sInstance != nil else {
            sInstance = DealerManager()
            return sInstance
        }
        
        return sInstance
    }
    
    func getAllDealersWithinGeoFence(location: CLLocation?, radius: Double?) -> [Dealer]? {
        guard let geoFenceCenter = location, let geoFenceRadius = radius, let dealers = mDealers else {
            return nil
        }
        
        var foundDealers = [Dealer]()
        
        for dealer in dealers {
            guard let dealerLatString = dealer.mLatitude, let dealerLongString = dealer.mLongitude, let dealerLat = Double(dealerLatString), let dealerLong = Double(dealerLongString) else {
                continue
            }
            
            let dealerLocation = CLLocation(latitude: dealerLat, longitude: dealerLong)
            let distanceFromGeoLocationCenterInMiles = dealerLocation.distance(from: geoFenceCenter) * METERS_TO_MILES_CONSTANT
            if (distanceFromGeoLocationCenterInMiles <= geoFenceRadius) {
                foundDealers.append(dealer)
            }
        }
        
        return foundDealers
    }
    
    func getByLocationQuery(locationQuery: CLLocation?, radius: Double?, onResult: @escaping (DataResult<[Dealer]>) -> Void){
        guard let dealersWithinGeoCodeFence = self.getAllDealersWithinGeoFence(location: locationQuery, radius: radius) else {
            onResult(DataResult(data: nil, isSuccess: false))
            return
        }
        
        onResult(DataResult(data: dealersWithinGeoCodeFence, isSuccess: true))
        
    }
    
    func getByGeocodedQuery(geocodeQuery: String?, radius: Double?, onResult: @escaping (DataResult<[Dealer]>) -> Void) {
        LocationUtil.geoCodeLocationString(locationString: geocodeQuery, onGeoCodeComplete: { (geoCodeResult) in
            
            guard let dealersWithinGeoCodeFence = self.getAllDealersWithinGeoFence(location: geoCodeResult.mData, radius: radius) else {
                onResult(DataResult(data: nil, isSuccess: false))
                return
            }
            
            onResult(DataResult(data: dealersWithinGeoCodeFence, isSuccess: true))
            
        })
    }
    
    func getAllWithinLocationRange(radius: Double?) -> [Dealer]? {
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
            if let dealerName = dealer.mBusinessName, dealerName.uppercased().range(of: dealerNameQuery.uppercased()) != nil {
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
