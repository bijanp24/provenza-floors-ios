//
//  Product.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class Product: Codable {

    var mID: String?
    var mEnabled: String?
    var mMfGrid: String?
    var mIsNew: String?
    var mFlooringType: String?
    var mCollection: String?
    var mDisplayWidth: String?
    var mWidthCategory: String?
    var mCommercialWarranty: String?
    var mResidentialWarranty: String?
    var mCoverage: String?
    var mSKU: String?
    var mGrade: String?
    var mB2BVideo: String?
    var mColorDisplayName: String?
    var mFileName: String?
    var mLightness: String?
    var mDescription: String?
    var mSpecie: String?
    var mFinishType: String?
    var mDisplayLength: String?
    var mThickness: String?
    var mDisplayThickness: String?
    var mInstallType: String?
    var mConstructionType: String?
    var mAvailability: String?
    var mWearLayer: String?
    var mWearRating: String?
    var mEdgeStyle: String?
    var mSurfaceStyle: String?
    var mLockingSystem: String?
    var mCertifications: String?
    var mUnderlayment: String?

    enum CodingKeys: String, CodingKey {
        case mID = "id"
        case mEnabled = "enabled"
        case mMfGrid = "mfgrid"
        case mIsNew = "IsNew"
        case mFlooringType = "flooringtype"
        case mCollection = "collection"
        case mDisplayWidth = "displaywidth"
        case mWidthCategory = "widthcategory"
        case mCommercialWarranty = "commercialwarranty"
        case mResidentialWarranty = "residentialwarranty"
        case mCoverage = "coverage"
        case mSKU = "sku"
        case mGrade = "grade"
        case mB2BVideo = "b2bvideo"
        case mColorDisplayName = "colorDisplayName"
        case mFileName = "fileName"
        case mLightness = "lightness"
        case mDescription = "description"
        case mSpecie = "specie"
        case mFinishType = "finishType"
        case mDisplayLength = "displaylength"
        case mThickness = "thickness"
        case mDisplayThickness = "displaythickness"
        case mInstallType = "installtype"
        case mConstructionType = "constructiontype"
        case mAvailability = "availability"
        case mWearLayer = "wearlayer"
        case mWearRating = "wearrating"
        case mEdgeStyle = "edgestyle"
        case mSurfaceStyle = "surfacestyle"
        case mLockingSystem = "lockingsystem"
        case mCertifications = "certifications"
        case mUnderlayment = "underlayment"
    }
}
