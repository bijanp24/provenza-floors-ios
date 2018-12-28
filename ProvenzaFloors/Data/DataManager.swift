//
//  DataManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/27/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class DataManager : WorkObserverManager {
    
    var mDealerRepository: DealerRepository?
    var mConfigRepository: ConfigRepository?
    
    var mListeners: [DataProgressUpdateListener]
    
    static var sInstance:DataManager? = nil
    
    init() {
        mListeners = [DataProgressUpdateListener]()
        mDealerRepository = DealerRepository()
        mConfigRepository = ConfigRepository()
    }
    
    func onObserverNotified(managedObserver: ManagedObserver) {
        guard let observerName = managedObserver.mName else {
            return
        }
        
        Logger.log("onObserverNotified with observer name \(observerName)")
        if (observerName == "getConfigFromServer") {
            notify(update: DataProgressUpdate(value: managedObserver.mProgress, description: "Loading config from server", isDone: false))
        }
    }
    
    static func getInstance() -> DataManager? {
        guard sInstance != nil else {
            sInstance = DataManager()
            return sInstance
        }
        
        return sInstance
    }
    
    func initData() {
        verifyAuthentication()
    }
    
    func verifyAuthentication() {
        AuthManager.getInstance()?.login(onSuccess: onAuthVerified, onFailure: { Logger.log("verifyAuthentication failure") })
    }
    
    func onAuthVerified() -> Void {
        notify(update: DataProgressUpdate(value: 0.0, description: "Loading app data", isDone: false))
        self.mConfigRepository?.getConfigFromServer(onSuccess: onConfigLoaded, onError: { Logger.log("Failed to get config from server!") }, getConfigObserver: ManagedObserver(name: "getConfigFromServer", manager: self))
    }
    
    func onConfigLoaded(config: Config?) -> Void {
        if let dealersVersion = config?.mDealerVersion {
            notify(update: DataProgressUpdate(value: 0.0, description: "Loading Provenza Dealers", isDone: false))
            loadDealers(version: dealersVersion, onLoaded: onDealersLoaded)
        }
    }
    
    func onDealersLoaded() -> Void {
        notify(update: DataProgressUpdate(value: 100.0, description: "Finished loading Provenza Dealers", isDone: true))
        notifyComplete()
    }
    
    func loadDealers(version: String, onLoaded: @escaping () -> Void) {
        Logger.log("loadDealers with version \(version)")
        DebugUtil.printDocumentsDirectory()
        let savedDealersVersionOptional = CacheManager.getSavedDealersVersion()
        if let savedDealersVersion = savedDealersVersionOptional, savedDealersVersion == version {
            Logger.log("We already have this saved dealer version SAVED = \(savedDealersVersion) SERVER CONFIG = \(version)")
            self.mDealerRepository?.getDealerDataFromLocalData(onResult: { (localDataResult) in
                guard let localReadResult = localDataResult.mIsSuccess, localReadResult == true, let resultData = localDataResult.mData else {
                    self.notifyError(error: "Error loading dealers from local database")
                    return
                }
                let serializedDealerData = self.mDealerRepository?.serializeDealersData(data: resultData)
                DealerManager.getInstance()?.setDealers(dealers: serializedDealerData?.mDealers)
                onLoaded()
            })
            return
        }
        
        let dealersPath = ServerMappingUtil.getDealersServerPath(versionNumber: version)
        mDealerRepository?.getDealersJsonFileFromServer(serverFilePath: dealersPath, onResult: { (result) in
            guard let resultSuccess = result.mIsSuccess, resultSuccess == true, let resultData = result.mData else {
                self.notifyError(error: "Error loading dealers from server")
                return
            }
            
            self.mDealerRepository?.saveDealersDataToJsonFile(data: resultData, onResult: { (saveResult) in
                guard let saveSuccess = saveResult.mIsSuccess, saveSuccess == true else {
                    self.notifyError(error: "Error saving dealers to local database")
                    return
                }
                
                CacheManager.setSavedDealersVersion(version: version)
                let serializedDealerData = self.mDealerRepository?.serializeDealersData(data: resultData)
                DealerManager.getInstance()?.setDealers(dealers: serializedDealerData?.mDealers)
                onLoaded()
            })
        })
        
        
        /*mDealerRepository?.getDealersFromServer(filePath: dealersPath, onResult: { (result) in
            guard let resultSuccess = result.mIsSuccess, let resultData = result.mData else {
                return
            }
            
            
            CacheManager.setSavedDealersVersion(version: version)
            DealerManager.getInstance()?.setDealers(dealers: resultData.mDealers)
            onLoaded()
        })*/
    }
    
    func addListener(listener: DataProgressUpdateListener) {
        mListeners.append(listener)
    }
    
    func notify(update: DataProgressUpdate) {
        for listener in mListeners {
            listener.onDataProgressUpdated(dataProgressUpdate: update)
        }
    }
    
    func notifyComplete() {
        for listener in mListeners {
            listener.onDataLoadComplete()
        }
    }
    
    func notifyError(error: String) {
        for listener in mListeners {
            listener.onDataProgressError(error: error)
        }
    }
    
}

protocol DataProgressUpdateListener {
    
    func onDataProgressUpdated(dataProgressUpdate: DataProgressUpdate?)
    
    func onDataProgressError(error: String)
    
    func onDataLoadComplete()
    
}
