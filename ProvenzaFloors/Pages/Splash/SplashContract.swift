//
//  SplashContract.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

protocol SplashView {
    func renderProgressDescription(description: String)
    
    func renderProgressValue(value: Double)
    
    func renderLoadError(error: String)
    
    func onDataLoaded()
    
    func onDataErrorNeedToBlockUser()
}

protocol SplashActions {
    func initData()
}
