//
//  SplashContract.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

protocol SplashView {
    func onDataLoaded()
    
    func onDataLoadProgressUpdated(progress: Double)
    
    func onDataLoadError()
}

protocol SplashActions {
    func initData()
}
