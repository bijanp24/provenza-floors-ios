//
//  DataProgressUpdate.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/27/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class DataProgressUpdate {
    
    var mValue: Double?
    var mDescription: String?
    var mIsDone: Bool?
    var mShouldRender: Bool?
    
    init (value: Double?, description: String?, isDone: Bool?, shouldRender: Bool?) {
        mValue = value
        mDescription = description
        mIsDone = isDone
        mShouldRender = shouldRender
    }
    
}
