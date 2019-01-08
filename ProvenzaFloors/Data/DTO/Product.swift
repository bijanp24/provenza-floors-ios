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
    let THICKNESS_UNIT_JSON_NODE = "thicknessUnit"
    let WIDTH_CATEGORY_JSON_NODE = "widthcategory"
    let FSC_JSON_NODE = "FSC"
    let USA_JSON_NODE = "USA"
    let COVERAGE_JSON_NODE = "coverage"
    let WIDTHSUNIT_JSON_NODE = "widthsunit"
    let WIDTHSTYPE_JSON_NODE = "widthstype"
    let WIDTHS_JSON_NODE = "widths"
    let SKU_JSON_NODE = "sku"
    let SGRADE_JSON_NODE = "sGrade"
    let COLOR_NAME_JSON_NODE = "colorName"
    let COLOR_DISPLAY_NAME = "colorDisplayName"
    let FILENAME_JSON_NODE = "fileName"
    let LIGHTNESS_JSON_NODE = "lightness"
    let GLOSSLEVEL_JSON_NODE = "glossLevel"
    let DESCRIPTION_JSON_NODE = "description"
    let SPECIE_MIXED_JSON_NODE = "specieMixed"
    let SPECIE_JSON_NODE = "specie"
    let SPECIE_MAP_JSON_NODE = "specieMap"
    
    
    var mID: String?
    var mEnabled: String?
    var mMfGrid: String?
    var mIsNew: String?
    var mFlooringType: String?
    var mCollection: String?
    var mDisplayWidth: String?
    var mThicknessUnit: String?
    var mWidthCategory: String?
    var mFSC: String?
    var mUSA: String?
    var mCoverage: String?
    var mWidthsUnit: String?
    var mWidthsType: String?
    var mWidths: String?
    var mSKU: String?
    var mSGrade: String?
    var mColorName: String?
    var mColorDisplayName: String?
    var mFileName: String?
    var mLightness: String?
    var mGlossLevel: String?
    var mDescription: String?
    var mSpecieMixed: String?
    var mSpecie: String?
    var mSpecieMap: String?
    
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
        mThicknessUnit = jsonMap[THICKNESS_UNIT_JSON_NODE] as? String
        mWidthCategory = jsonMap[WIDTH_CATEGORY_JSON_NODE] as? String
        mFSC = jsonMap[FSC_JSON_NODE] as? String
        mUSA = jsonMap[USA_JSON_NODE] as? String
        mCoverage = jsonMap[COVERAGE_JSON_NODE] as? String
        mWidthsUnit = jsonMap[WIDTHSUNIT_JSON_NODE] as? String
        mWidthsType = jsonMap[WIDTHSTYPE_JSON_NODE] as? String
        mWidths = jsonMap[WIDTHS_JSON_NODE] as? String
        mSKU = jsonMap[SKU_JSON_NODE] as? String
        mSGrade = jsonMap[SGRADE_JSON_NODE] as? String
        mColorName = jsonMap[COLOR_NAME_JSON_NODE] as? String
        mColorDisplayName = jsonMap[COLOR_DISPLAY_NAME] as? String
        mFileName = jsonMap[FILENAME_JSON_NODE] as? String
        mLightness = jsonMap[LIGHTNESS_JSON_NODE] as? String
        mGlossLevel = jsonMap[GLOSSLEVEL_JSON_NODE] as? String
        mDescription = jsonMap[DESCRIPTION_JSON_NODE] as? String
        mSpecieMixed = jsonMap[SPECIE_MIXED_JSON_NODE] as? String
        mSpecie = jsonMap[SPECIE_JSON_NODE] as? String
        mSpecieMap = jsonMap[SPECIE_MAP_JSON_NODE] as? String
        
    }
    
}
