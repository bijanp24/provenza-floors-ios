//
//  LocationUtil.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/30/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import CoreLocation

class LocationUtil {
    
    
    
    static func geoCodeLocationString(locationString: String?, onGeoCodeComplete: @escaping(DataResult<CLLocation>) -> Void) {
        guard let location = locationString else {
            onGeoCodeComplete(DataResult(data: nil, isSuccess: false))
            return
        }
        
        let geoCoder = CLGeocoder()
        geoCoder.geocodeAddressString(location) { (placemarks, error) in
            guard let foundPlaces = placemarks, !foundPlaces.isEmpty else {
                onGeoCodeComplete(DataResult(data: nil, isSuccess: false))
                return
            }
            
            let geoCodedPlace = foundPlaces[0]
            guard let geoCodedLocation = geoCodedPlace.location else {
                onGeoCodeComplete(DataResult(data: nil, isSuccess: false))
                return
            }
            
            onGeoCodeComplete(DataResult(data: geoCodedLocation, isSuccess: true))
        }
    }
    
}
