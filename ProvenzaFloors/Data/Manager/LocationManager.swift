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
        switch mLocationManager.authorizationStatus {
        case .notDetermined:
            mLocationManager.requestWhenInUseAuthorization()
        case .restricted, .denied:
            break
        case .authorizedAlways, .authorizedWhenInUse:
            mLocationManager.desiredAccuracy = kCLLocationAccuracyBest
            mLocationManager.startUpdatingLocation()
        @unknown default:
            break
        }
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .notDetermined, .restricted, .denied:
            break
        case .authorizedAlways, .authorizedWhenInUse:
            mLocationManager.desiredAccuracy = kCLLocationAccuracyBest
            mLocationManager.startUpdatingLocation()
            guard let observers = mObservers else { return }
            for observer in observers {
                observer.onLocationPermissionChanged()
            }
        @unknown default:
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
