//
//  DealerPresenter.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/27/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import CoreLocation

class DealerPresenter : DealerActions, LocationObserver {
    
    var mView: DealerView?
    var mDealerFetcher: DealerFetcher?
    var mSuggestionFetcher: SuggestionFetcher?
    
    //Do we place this here?
    var mCurrentLocation: CLLocation?
    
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
            case .RetailerName:
                Logger.log("Currently don't support pressing search while searching by dealer name")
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
            case .RetailerName:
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
    
    func searchByCity(query: String?, radius: String?) {
        guard let queryRadius = radius else {
            return
        }
        
        mDealerFetcher?.getByGeocodedQuery(geocodeQuery: query, radius: Double(queryRadius), onResult: {(geoCodeResult) in
            if let isSuccess = geoCodeResult.mIsSuccess, let geocodeDealers = geoCodeResult.mData, isSuccess == true, geocodeDealers.count > 0 {
                self.mView?.onDealersLoaded(dealers: geoCodeResult.mData)
                return
            }
            
            self.mView?.onNoDealersFound()
        })
    }
    
    func searchByZipCode(query: String?, radius: String?) {
        guard let queryRadius = radius else {
            return
        }
        
        mDealerFetcher?.getByGeocodedQuery(geocodeQuery: query, radius: Double(queryRadius), onResult: {(geoCodeResult) in
            if let isSuccess = geoCodeResult.mIsSuccess, let geocodeDealers = geoCodeResult.mData, isSuccess == true, geocodeDealers.count > 0 {
                self.mView?.onDealersLoaded(dealers: geoCodeResult.mData)
                return
            }
            
            self.mView?.onNoDealersFound()
        })
    }
    
    func searchByCurrentLocation(radius: String?) {
        guard let queryRadius = radius else {
            return
        }
        
        mDealerFetcher?.getByLocationQuery(locationQuery: mCurrentLocation, radius: Double(queryRadius), onResult: {(locationQueryResult) in
            if let isSuccess = locationQueryResult.mIsSuccess, let locationDealers = locationQueryResult.mData, isSuccess == true, locationDealers.count > 0 {
                self.mView?.onDealersLoaded(dealers: locationQueryResult.mData)
                return
            }
            
            self.mView?.onNoDealersFound()
        })
        
        Logger.log("Search by current location called.")
    }
    
    func startLocationService() {
        LocationManager.getInstance()?.mObservers?.append(self)
        LocationManager.getInstance()?.startLocationService()
    }
    
    func onLocationLoaded(location: CLLocation) {
        mCurrentLocation = location
        Logger.log("Current Location loaded.")
        mView?.onCurrentLocationLoaded()
    }
    
    func locationPermissionDenied() {
        mView?.onCurrentLocationPermissionDenied()
    }
    
    func onLocationPermissionChanged() {
        mView?.onCurrentLocationPermissionAccepted()
    }

}
