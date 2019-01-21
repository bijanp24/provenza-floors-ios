//
//  Dealer.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class Dealer{
    
    let ID_JSON_NODE = "id"
    let BUSINESS_NAME_JSON_NODE = "businessName"
    let ADDRESS_JSON_NODE = "address"
    let ADDRESS2_JSON_NODE = "address2"
    let STATE_JSON_NODE = "state"
    let CITY_JSON_NODE = "city"
    let ZIP_JSON_NODE = "zip"
    let COUNTRY_JSON_NODE = "country"
    let PHONE_JSON_NODE = "phone"
    let EMAIL_JSON_NODE = "email"
    let WEBSITE_JSON_NODE = "website"
    let OPERATION_HOURS_JSON_NODE = "operationhours"
    let LATITUDE_JSON_NODE = "latitude"
    let LONGITUDE_JSON_NODE = "longitude"
    let ENABLE_JSON_NODE = "enable"
    //TODO will be added in JSON
    let IS_BLACKLISTED_JSON_NODE = "isBlacklisted"
    let FACEBOOK_JSON_NODE = "facebook"
    
    var mID : String?
    var mBusinessName : String?
    var mAddress : String?
    var mAddress2 : String?
    var mState : String?
    var mCity : String?
    var mZip : String?
    var mCountry : String?
    var mPhone : String?
    var mEmail : String?
    var mWebsite : String?
    var mOperationHours : String?
    var mLatitude : String?
    var mLongitude : String?
    var mEnable : String?
    var mIsBlackListed: Bool?
    
    var mFacebook : String?
    
    init(jsonMapOptional: [String: Any]?){
        
        guard let jsonMap = jsonMapOptional else {
            return
        }
        
        mID = jsonMap[ID_JSON_NODE] as? String
        mBusinessName = jsonMap[BUSINESS_NAME_JSON_NODE] as? String
        mAddress = jsonMap[ADDRESS_JSON_NODE] as? String
        mAddress2 = jsonMap[ADDRESS2_JSON_NODE] as? String
        mState = jsonMap[STATE_JSON_NODE] as? String
        mCity = jsonMap[CITY_JSON_NODE] as? String
        mZip = jsonMap[ZIP_JSON_NODE] as? String
        mCountry = jsonMap[COUNTRY_JSON_NODE] as? String
        mPhone = jsonMap[PHONE_JSON_NODE] as? String
        mEmail = jsonMap[EMAIL_JSON_NODE] as? String
        mWebsite = jsonMap[WEBSITE_JSON_NODE] as? String
        mOperationHours = jsonMap[OPERATION_HOURS_JSON_NODE] as? String
        mLatitude = jsonMap[LATITUDE_JSON_NODE] as? String
        mLongitude = jsonMap[LONGITUDE_JSON_NODE] as? String
        mEnable = jsonMap[ENABLE_JSON_NODE] as? String
        //TODO mIsBlackListed = jsonMap[IS_BLACKLISTED_JSON_NODE] as? Bool
        mIsBlackListed = false
        mFacebook = jsonMap[FACEBOOK_JSON_NODE] as? String
    }

}
