//
//  SearchSuggestion.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/28/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class SearchSuggestion<T> : AnySuggestion {
    
    var mData: T?
    var mName: String?
    var mType: SuggestionType?
    
    init(data: T?, name: String?, type: SuggestionType?) {
        mData = data
        mName = name
        mType = type
    }
    
    func getSuggestionType() -> SuggestionType? {
        return mType
    }
    
    func getSuggestionName() -> String? {
        return mName
    }
}

enum SuggestionType {
    case Dealer
    case State
}

protocol AnySuggestion {
    func getSuggestionType() -> SuggestionType?
    
    func getSuggestionName() -> String?
}

