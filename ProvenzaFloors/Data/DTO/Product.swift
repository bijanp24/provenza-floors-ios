//
//  Product.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class Product {
    
    let ID_JSON_NODE = "id"
    let ENABLED_JSON_NODE = "enabled"
    let MFGRID_JSON_NODE = "mfgrid"
    let IS_NEW_JSON_NODE = "IsNew"
    let FLOORING_TYPE_JSON_NODE = "flooringtype"
    let COLLECTION_JSON_NODE = "collection"
    let DISPLAYWIDTH_JSON_NODE = "displaywidth"
    let WIDTH_CATEGORY_JSON_NODE = "widthcategory"
    let COMMERCIAL_WARRANTY_JSON_NODE = "commercialwarranty"
    let RESIDENTIAL_WARRANTY_JSON_NODE = "residentialwarranty"
    let COVERAGE_JSON_NODE = "coverage"
    let SKU_JSON_NODE = "sku"
    let GRADE_JSON_NODE = "grade"
    let B2B_VIDEO_JSON_NODE = "b2bvideo"
    let COLOR_DISPLAY_NAME = "colorDisplayName"
    let FILENAME_JSON_NODE = "fileName"
    let LIGHTNESS_JSON_NODE = "lightness"
    let DESCRIPTION_JSON_NODE = "description"
    let SPECIE_JSON_NODE = "specie"
    let FINISH_TYPE_JSON_NODE = "finishType"
    let DISPLAY_LENGTH_JSON_NODE = "displaylength"
    let THICKNESS_JSON_NODE = "thickness"
    let DISPLAY_THICKNESS_JSON_NODE = "displaythickness"
    let INSTALL_TYPE_JSON_NODE = "installtype"
    let CONSTRUCTION_TYPE_JSON_NODE = "constructiontype"
    let AVAILABILITY_JSON_NODE = "availability"
    let WEAR_LAYER_JSON_NODE = "wearlayer"
    let WEARRATING_STYLE_JSON_NODE = "wearrating"
    let EDGE_STYLE_JSON_NODE = "edgestyle"
    let SURFACE_STYLE_JSON_NODE = "surfacestyle"
    let LOCKING_SYSTEM_JSON_NODE = "lockingsystem"
    let CERTIFICATIONS_JSON_NODE = "certifications"
    let UNDERLAYMENT_JSON_NODE = "underlayment"

    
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
    
    init(jsonMapOptional: [String: Any]?){
        
        guard let jsonMap = jsonMapOptional else {
            return
        }
        
        mID = jsonMap[ID_JSON_NODE] as? String
        mEnabled = jsonMap[ENABLED_JSON_NODE] as? String
        mMfGrid = jsonMap[MFGRID_JSON_NODE] as? String
        mIsNew = jsonMap[IS_NEW_JSON_NODE] as? String
        mFlooringType = jsonMap[FLOORING_TYPE_JSON_NODE] as? String
        mCollection = jsonMap[COLLECTION_JSON_NODE] as? String
        mDisplayWidth = jsonMap[DISPLAYWIDTH_JSON_NODE] as? String
        mWidthCategory = jsonMap[WIDTH_CATEGORY_JSON_NODE] as? String
        mCommercialWarranty = jsonMap[COMMERCIAL_WARRANTY_JSON_NODE] as? String
        mResidentialWarranty = jsonMap[RESIDENTIAL_WARRANTY_JSON_NODE] as? String
        mCoverage = jsonMap[COVERAGE_JSON_NODE] as? String
        mSKU = jsonMap[SKU_JSON_NODE] as? String
        mGrade = jsonMap[GRADE_JSON_NODE] as? String
        mB2BVideo = jsonMap[B2B_VIDEO_JSON_NODE] as? String
        mColorDisplayName = jsonMap[COLOR_DISPLAY_NAME] as? String
        mFileName = jsonMap[FILENAME_JSON_NODE] as? String
        mLightness = jsonMap[LIGHTNESS_JSON_NODE] as? String
        mDescription = jsonMap[DESCRIPTION_JSON_NODE] as? String
        mSpecie = jsonMap[SPECIE_JSON_NODE] as? String
        mFinishType = jsonMap[FINISH_TYPE_JSON_NODE] as? String
        mDisplayLength = jsonMap[DISPLAY_LENGTH_JSON_NODE] as? String
        mThickness = jsonMap[THICKNESS_JSON_NODE] as? String
        mDisplayThickness = jsonMap[DISPLAY_THICKNESS_JSON_NODE] as? String
        mInstallType = jsonMap[INSTALL_TYPE_JSON_NODE] as? String
        mConstructionType = jsonMap[CONSTRUCTION_TYPE_JSON_NODE] as? String
        mAvailability = jsonMap[AVAILABILITY_JSON_NODE] as? String
        mWearLayer = jsonMap[WEAR_LAYER_JSON_NODE] as? String
        mWearRating = jsonMap[WEARRATING_STYLE_JSON_NODE] as? String
        mEdgeStyle = jsonMap[EDGE_STYLE_JSON_NODE] as? String
        mSurfaceStyle = jsonMap[SURFACE_STYLE_JSON_NODE] as? String
        mLockingSystem = jsonMap[LOCKING_SYSTEM_JSON_NODE] as? String
        mCertifications = jsonMap[CERTIFICATIONS_JSON_NODE] as? String
        mUnderlayment = jsonMap[UNDERLAYMENT_JSON_NODE] as? String
        

    }
    
    func getJsonMap() -> [String: Any] {
        let jsonMap : [String : Any] = [
            ID_JSON_NODE : mID as Any,
            ENABLED_JSON_NODE : mEnabled as Any,
            MFGRID_JSON_NODE : mMfGrid as Any,
            IS_NEW_JSON_NODE : mIsNew as Any,
            FLOORING_TYPE_JSON_NODE : mFlooringType as Any,
            COLLECTION_JSON_NODE : mCollection as Any,
            DISPLAYWIDTH_JSON_NODE : mDisplayWidth as Any,
            WIDTH_CATEGORY_JSON_NODE : mWidthCategory as Any,
            COMMERCIAL_WARRANTY_JSON_NODE : mCommercialWarranty as Any,
            RESIDENTIAL_WARRANTY_JSON_NODE : mResidentialWarranty as Any,
            COVERAGE_JSON_NODE : mCoverage as Any,
            SKU_JSON_NODE : mSKU as Any,
            GRADE_JSON_NODE : mGrade as Any,
            B2B_VIDEO_JSON_NODE : mB2BVideo as Any,
            COLOR_DISPLAY_NAME : mColorDisplayName as Any,
            FILENAME_JSON_NODE : mFileName as Any,
            LIGHTNESS_JSON_NODE : mLightness as Any,
            DESCRIPTION_JSON_NODE : mDescription as Any,
            SPECIE_JSON_NODE : mSpecie as Any,
            FINISH_TYPE_JSON_NODE : mFinishType as Any,
            DISPLAY_LENGTH_JSON_NODE : mDisplayLength as Any,
            THICKNESS_JSON_NODE : mThickness as Any,
            DISPLAY_THICKNESS_JSON_NODE : mDisplayThickness as Any,
            INSTALL_TYPE_JSON_NODE : mInstallType as Any,
            CONSTRUCTION_TYPE_JSON_NODE : mConstructionType as Any,
            AVAILABILITY_JSON_NODE : mAvailability as Any,
            WEAR_LAYER_JSON_NODE : mWearLayer as Any,
            WEARRATING_STYLE_JSON_NODE : mWearRating as Any,
            EDGE_STYLE_JSON_NODE : mEdgeStyle as Any,
            SURFACE_STYLE_JSON_NODE : mSurfaceStyle as Any,
            LOCKING_SYSTEM_JSON_NODE : mLockingSystem as Any,
            CERTIFICATIONS_JSON_NODE : mCertifications as Any,
            UNDERLAYMENT_JSON_NODE : mUnderlayment as Any
            
            
        ]
        return jsonMap
    }
    
}
