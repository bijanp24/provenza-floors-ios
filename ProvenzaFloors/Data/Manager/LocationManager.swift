//
//  LocationManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/30/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import CoreLocation

class LocationManager : NSObject, CLLocationManagerDelegate{
    
    static var sInstance: LocationManager? = nil
    
    var mObservers: [LocationObserver]?
    
    let mLocationManager: CLLocationManager
    
    static func getInstance() -> LocationManager? {
        
        guard sInstance != nil else {
            sInstance = LocationManager()
            return sInstance
        }
        
        return sInstance
    }
    
    override init() {
        mLocationManager = CLLocationManager()
    }
    
    func startLocationService() {
        mLocationManager.delegate = self
        switch CLLocationManager.authorizationStatus() {
            
        case .notDetermined:
            mLocationManager.requestWhenInUseAuthorization()
            break
        case .restricted:
            //TODO
            break
        case .denied:
            publishPermissionDenied()
            break
        case .authorizedAlways:
            break
        case .authorizedWhenInUse:
            break
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        Logger.log("didUpdateLocations called.")
    }
    
    func getCurrentLocation(){
        
    }
    
    func publishPermissionDenied(){
        guard let observers = mObservers else {
            return
        }
        for observer in observers {
            observer.locationPermissionDenied()
        }
    }
    
    func publishLocation (location: CLLocation) {
        guard let observers = mObservers else {
            return
        }
        for observer in observers {
            observer.onLocationLoaded(location: location)
        }
    }
    
}

protocol LocationObserver {
    func locationPermissionDenied()
    
    func onLocationLoaded(location: CLLocation)
    
}
