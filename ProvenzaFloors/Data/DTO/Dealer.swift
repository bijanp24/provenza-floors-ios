//
//  Dealer.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class Dealer: Codable {

    var mID: String?
    var mBusinessName: String?
    var mAddress: String?
    var mAddress2: String?
    var mState: String?
    var mCity: String?
    var mZip: String?
    var mCountry: String?
    var mPhone: String?
    var mEmail: String?
    var mWebsite: String?
    var mOperationHours: String?
    var mLatitude: String?
    var mLongitude: String?
    var mEnable: String?
    var mIsBlackListed: Bool?
    var mFacebook: String?

    enum CodingKeys: String, CodingKey {
        case mID = "id"
        case mBusinessName = "businessName"
        case mAddress = "address"
        case mAddress2 = "address2"
        case mState = "state"
        case mCity = "city"
        case mZip = "zip"
        case mCountry = "country"
        case mPhone = "phone"
        case mEmail = "email"
        case mWebsite = "website"
        case mOperationHours = "operationhours"
        case mLatitude = "latitude"
        case mLongitude = "longitude"
        case mEnable = "enable"
        case mIsBlackListed = "isBlacklisted"
        case mFacebook = "facebook"
    }
}
