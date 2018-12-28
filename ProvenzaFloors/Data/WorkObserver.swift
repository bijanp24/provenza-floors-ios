//
//  WorkObserver.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/27/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

protocol WorkObserver {
    func onProgressUpdated(progress: Double)
}

class ManagedObserver : WorkObserver {
    
    var mName: String?
    var mProgress: Double?
    var mManager: WorkObserverManager?
    
    init(name: String?, manager: WorkObserverManager?) {
        mName = name
        mManager = manager
    }
    
    func onProgressUpdated(progress: Double) {
        mProgress = progress
        mManager?.onObserverNotified(managedObserver: self)
    }
    
}

protocol WorkObserverManager {
    func onObserverNotified(managedObserver: ManagedObserver)
}
