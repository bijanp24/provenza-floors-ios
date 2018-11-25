//
//  DataResult.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class DataResult<T> {
    
    var mIsSuccess: Bool?
    var mData: T?
    
    init(data: T?, isSuccess: Bool?) {
        mData = data
        mIsSuccess = isSuccess
    }
    
}
