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
        mObservers = [LocationObserver]()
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
            //publishPermissionDenied()
            break
        case .authorizedAlways:
            mLocationManager.desiredAccuracy = kCLLocationAccuracyBest
            mLocationManager.startUpdatingLocation()
            break
        case .authorizedWhenInUse:
            mLocationManager.desiredAccuracy = kCLLocationAccuracyBest
            mLocationManager.startUpdatingLocation()
            break
        }
        
        
    }
    
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        switch status {
            
            case .notDetermined:
                break
            case .restricted:
                break
            case .denied:
                break
            case .authorizedAlways,
                 .authorizedWhenInUse:
                 mLocationManager.desiredAccuracy = kCLLocationAccuracyBest
                 mLocationManager.startUpdatingLocation()
                 guard let observers = mObservers else {
                     return
                 }
                 for observer in observers {
                     observer.onLocationPermissionChanged()
                 }
                 break
        }
        
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        guard let userLocation = manager.location else {
            return
        }
        //does this work?
        manager.stopUpdatingLocation()
        self.publishLocation(location: userLocation)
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
    
    func onLocationLoaded(location: CLLocation) //maybe don't do this and store the location here
    
    func onLocationPermissionChanged()
}
