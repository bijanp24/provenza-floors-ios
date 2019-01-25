//
//  SearchPickerImpl.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/28/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class SearchTypePickerImpl : NSObject, UIPickerViewDelegate, UIPickerViewDataSource, SearchFilter {
    typealias T = SearchTypeOption
    
    var searchTypePickerDelegate: SearchTypePickerDelegate?
    
    var mSearchTypes: [SearchTypeOption] = [
            SearchTypeOption(title: "Retailer Name", type: SearchType.RetailerName),
            SearchTypeOption(title: "State", type: SearchType.State),
            SearchTypeOption(title: "City", type: SearchType.City),
            SearchTypeOption(title: "Zip Code", type: SearchType.ZipCode),
            SearchTypeOption(title: "Current Location", type: SearchType.CurrentLocation)
    ]
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return mSearchTypes.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return mSearchTypes[row].mTitle
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        let searchType = mSearchTypes[row]
        self.searchTypePickerDelegate?.handleSearchTypePickerSelected(searchTypeOption: searchType)
    }
    
    func getValueForIndex(index: Int) -> SearchTypeOption? {
        return mSearchTypes[index]
    }
    
    func getIndexForValue(value: SearchTypeOption) -> Int? {
        var index: Int = 0
        for searchType in mSearchTypes {
            if (searchType.mType == value.mType) {
                return index
            }
            index += 1
        }
        return nil
    }
}

class SearchRadiusPickerImpl : NSObject, UIPickerViewDelegate, UIPickerViewDataSource, SearchFilter {
    typealias T = String
    
    var mSearchRadii: [String] = ["10", "25", "50"]
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return mSearchRadii.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return mSearchRadii[row]
    }
    
    func getValueForIndex(index: Int) -> String? {
        return mSearchRadii[index]
    }
    
    //Not needed yet
    func getIndexForValue(value: String) -> Int? {
        return nil
    }
}

protocol SearchFilter {
    associatedtype T
    func getValueForIndex(index: Int) -> T?
    
    func getIndexForValue(value: T) -> Int?
}

protocol SearchTypePickerDelegate {
    func handleSearchTypePickerSelected(searchTypeOption: SearchTypeOption?)
}

class SearchTypeOption {
    var mTitle: String?
    var mType: SearchType?
    
    init(title: String?, type: SearchType?) {
        mTitle = title
        mType = type
    }
}

enum SearchType {
    case RetailerName
    case State
    case City
    case ZipCode
    case CurrentLocation
}
