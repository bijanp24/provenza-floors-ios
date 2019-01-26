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
    var mHomePageRepository: HomepageRepository?
    var mImagesRepository: ImageRepository?
    var mCollectionsRepository: CollectionsRepository?
    var mFavoritesRepository: FavoriteRepository?
    
    var mListeners: [DataProgressUpdateListener]
    
    var mConfig: Config?
    
    let INITIAL_VERSION: String = "1.0.0"
    
    static var sInstance:DataManager? = nil
    
    init() {
        mListeners = [DataProgressUpdateListener]()
        mDealerRepository = DealerRepository()
        mConfigRepository = ConfigRepository()
        mHomePageRepository = HomepageRepository()
        mImagesRepository = ImageRepository()
        mCollectionsRepository = CollectionsRepository()
        mFavoritesRepository = FavoriteRepository()
    }
    
    func hasStableLocalData() -> Bool {
        return (CacheManager.getSavedImagesVersion() != nil
            && CacheManager.getSavedDealersVersion() != nil
            && CacheManager.getSavedCollectionsVersion() != nil
            && CacheManager.getSavedHomepageVersion() != nil
            && CacheManager.getSavedHomepageImagesVersion() != nil)
    }
    
    func loadAllLocalDataIntoMemory(onLoaded: @escaping () -> Void, onError: @escaping () -> Void) {
        mDealerRepository?.getDealerDataFromLocalData(onResult: { (dealerDataResult) in
            guard let dealerData = dealerDataResult.mData else {
                onError()
                return
            }
            
            let serializedDealerData = self.mDealerRepository?.serializeDealersData(data: dealerData)
            DealerManager.getInstance()?.setDealers(dealers: serializedDealerData?.mDealers)
            
            self.mCollectionsRepository?.getProductDataFromLocalData(onResult: {(productDataResult) in
                guard let productData = productDataResult.mData else {
                    onError()
                    return
                }
                
                let serializedProductData = self.mCollectionsRepository?.serializeProductsData(data: productData)
                ProductManager.getInstance()?.setProducts(products: serializedProductData?.mProducts)
                
                self.mHomePageRepository?.getHomepageDataFromLocalData(onResult: {(homePageDataResult) in
                    guard let homePageData = homePageDataResult.mData else {
                        onError()
                        return
                    }
                    
                    let homePageObject = self.mHomePageRepository?.serializeHomepageToMemory(data: homePageData)
                    HomepageManager.getInstance()?.setHomepage(homepage: homePageObject)
                    
                    self.mFavoritesRepository?.getFavoriteDataFromLocalData(onResult: { (favoriteDataResult) in
                        guard let favoritesData = favoriteDataResult.mData else {
                            onError()
                            return
                        }
                        let serializedFavoriteData = self.mFavoritesRepository?.serializeFavoritesData(data: favoritesData)
                        FavoriteManager.getInstance()?.setFavorites(products: serializedFavoriteData?.mFavorites)
                        onLoaded()
                    })
                })
            })
        })
    }
    
    func onObserverNotified(managedObserver: ManagedObserver) {
        guard let observerName = managedObserver.mName else {
            return
        }
        
        Logger.log("onObserverNotified with observer name \(observerName)")
        
        if (observerName == "getConfigFromServer") {
            notify(update: DataProgressUpdate(value: managedObserver.mProgress, description: "Loading config from server", isDone: false, shouldRender: false))
        }
        if (observerName == "downloadHomepageZipObserver") {
            notify(update: DataProgressUpdate(value: managedObserver.mProgress, description: "Loading Collections", isDone: false, shouldRender: true))
        }
 
        if (observerName == "downloadImagesZipObserver") {
            notify(update: DataProgressUpdate(value: managedObserver.mProgress, description: "Loading Products", isDone: false, shouldRender: true))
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
        notify(update: DataProgressUpdate(value: 0.0, description: "Loading app data", isDone: false, shouldRender: false))
        self.mConfigRepository?.getConfigFromServer(onSuccess: onConfigLoaded, onError: {
            Logger.log("Failed to get config from server!")
            self.notifyError(error: "Failed to get config from server!")
        }, getConfigObserver: ManagedObserver(name: "getConfigFromServer", manager: self))
    }
    
    func onConfigLoaded(config: Config?) -> Void {
        mConfig = config
        if let dealersVersion = config?.mDealerVersion {
            notify(update: DataProgressUpdate(value: 0.0, description: "Loading Provenza Retailers", isDone: false, shouldRender: false))
            loadDealers(version: dealersVersion, onLoaded: onDealersLoaded)
        }
    }
    
    func loadHomePage(onLoaded: @escaping () -> Void) {
        //notify(update: DataProgressUpdate(value: 0.0, description: "Loading Collections", isDone: false, shouldRender: false))
        guard let homePageVersion = mConfig?.mHomePageVersion, let homePageImageVersion = mConfig?.mHomePageImagesVersion else {
            notifyError(error: "Config error")
            return
        }
        let savedHomepageVersionOptional = CacheManager.getSavedHomepageVersion()
        if let savedHomepageVersion = savedHomepageVersionOptional, savedHomepageVersion == homePageVersion {
            Logger.log("We already have this saved homepage version SAVED = \(savedHomepageVersion) SERVER CONFIG = \(homePageVersion)")
            mHomePageRepository?.getHomepageDataFromLocalData(onResult: { (localDataResult) in
                guard let localReadResult = localDataResult.mIsSuccess, localReadResult == true, let resultData = localDataResult.mData else {
                    self.notifyError(error: "Error loading homepage json from local database")
                    return
                }
                let homePageObject = self.mHomePageRepository?.serializeHomepageToMemory(data: resultData)
                HomepageManager.getInstance()?.setHomepage(homepage: homePageObject)
                
                let savedHomepageImagesVersionOptional = CacheManager.getSavedHomepageImagesVersion()
                if let savedHomepageImagesVersion = savedHomepageImagesVersionOptional, savedHomepageImagesVersion == homePageImageVersion {
                    onLoaded()
                    return
                }
                
                let homePageImagesPath = ServerMappingUtil.getHomepageImagesServerPath(versionNumber: homePageImageVersion)
                self.mHomePageRepository?.downloadAndSaveZippedHomepageImages(filePath: homePageImagesPath, downloadHomepageZipObserver: ManagedObserver(name: "downloadHomepageZipObserver", manager: self)) { (downloadAndSaveResult) in
                    guard let isDownloadAndSaveSuccess = downloadAndSaveResult.mIsSuccess, isDownloadAndSaveSuccess == true else {
                        Logger.log("DownloadAndSaveZippedHomepageImages failed!")
                        self.notifyError(error: "Error downloading Collection images")
                        return
                    }
                    
                    self.mHomePageRepository?.processDownloadedHomepageImages(onResult: { (processHomePageImagesResult) in
                        if let isSuccess = processHomePageImagesResult.mIsSuccess, isSuccess == true {
                            CacheManager.setSavedHomepageImagesVersion(version: homePageImageVersion)
                            onLoaded()
                            return
                        }
                        
                        self.notifyError(error: "Error downloading Collection images")
                    })
                }
            })
            return
        }
        
        let homePagePath = ServerMappingUtil.getHomepageServerPath(versionNumber: homePageVersion)
        mHomePageRepository?.getHomepageFromServer(filePath: homePagePath, onResult: { (homePageResult) in
            guard let homePageData = homePageResult.mData else {
                self.notifyError(error: "Homepage error")
                return
            }
            
            let homePageObject = self.mHomePageRepository?.serializeHomepageToMemory(data: homePageData)
            HomepageManager.getInstance()?.setHomepage(homepage: homePageObject)
            
            self.mHomePageRepository?.saveHomepageDataToJsonFile(data: homePageData, onResult: {(saveResult) in
                guard let saveSuccess = saveResult.mIsSuccess, saveSuccess == true else {
                    self.notifyError(error: "Error saving dealers to local database")
                    return
                }
                
                CacheManager.setSavedHomepageVersion(version: homePageVersion)
                let savedHomepageImagesVersionOptional = CacheManager.getSavedHomepageImagesVersion()
                if let savedHomepageImagesVersion = savedHomepageImagesVersionOptional, savedHomepageImagesVersion == homePageImageVersion {
                    onLoaded()
                    return
                }
                
                let homePageImagesPath = ServerMappingUtil.getHomepageImagesServerPath(versionNumber: homePageImageVersion)
                self.mHomePageRepository?.downloadAndSaveZippedHomepageImages(filePath: homePageImagesPath, downloadHomepageZipObserver: ManagedObserver(name: "downloadHomepageZipObserver", manager: self)) { (downloadAndSaveResult) in
                    guard let isDownloadAndSaveSuccess = downloadAndSaveResult.mIsSuccess, isDownloadAndSaveSuccess == true else {
                        Logger.log("DownloadAndSaveZippedHomepageImages failed!")
                        self.notifyError(error: "Error downloading Collection images")
                        return
                    }
                    
                    self.mHomePageRepository?.processDownloadedHomepageImages(onResult: { (processHomePageImagesResult) in
                        if let isSuccess = processHomePageImagesResult.mIsSuccess, isSuccess == true {
                            CacheManager.setSavedHomepageImagesVersion(version: homePageImageVersion)
                            onLoaded()
                            return
                        }
                        
                        self.notifyError(error: "Error downloading Collection images")
                    })
                }
                
            })

        })
    }
    
    func onDealersLoaded() -> Void {
        notify(update: DataProgressUpdate(value: 100.0, description: "Finished loading Provenza Retailers", isDone: true, shouldRender: false))
        loadHomePage(onLoaded: onHomePageLoaded)
    }
    
    func onHomePageLoaded() {
        notify(update: DataProgressUpdate(value: 100.0, description: "Finished loading Collections", isDone: true, shouldRender: false))
        verifyInitialImagesAreLoaded(onLoaded: onInitialImagesVerified)
    }
    
    func verifyInitialImagesAreLoaded(onLoaded: @escaping () -> Void) {
        let savedImagesVersionOptional = CacheManager.getSavedImagesVersion()
        if savedImagesVersionOptional != nil {
            Logger.log("We already have a saved images version before. So we can carry on and sync with the server")
            onLoaded()
            return
        }
        
        Logger.log("We don't have a saved version so we are starting with the the initial 1.0.0")
        loadImages(version: INITIAL_VERSION, onLoaded: onLoaded)
    }
    
    func onInitialImagesVerified() {
        guard let version = mConfig?.mImagesVersion else {
            notifyError(error: "Config error")
            return
        }
        
        loadImages(version: version, onLoaded: onImagesLoaded)
    }
    
    func onImagesLoaded() {
        notify(update: DataProgressUpdate(value: 100.0, description: "Finished loading Products", isDone: true, shouldRender: false))
        guard let version = mConfig?.mCollectionsVersion else {
            notifyError(error: "Config error")
            return
        }
        loadCollections(version: version, onLoaded: onCollectionsLoaded)
    }
    
    func onCollectionsLoaded() {
        notify(update: DataProgressUpdate(value: 100.0, description: "Finished loading Collections", isDone: true, shouldRender: false))
        loadFavorites(onLoaded: onFavoritesLoaded)
    }
    
    func onFavoritesLoaded() {
        notify(update: DataProgressUpdate(value: 100.0, description: "Finished loading Favorites", isDone: true, shouldRender: false))
        notifyComplete()
    }
    
    func loadFavorites(onLoaded: @escaping () -> Void) {
        Logger.log("loadFavorites")
        mFavoritesRepository?.getFavoriteDataFromLocalData(onResult: { (localDataResult) in
            guard let localReadResult = localDataResult.mIsSuccess, localReadResult == true, let resultData = localDataResult.mData else {
                //file not exist
                onLoaded()
                return
            }
            let serializedFavoriteData = self.mFavoritesRepository?.serializeFavoritesData(data: resultData)
            FavoriteManager.getInstance()?.setFavorites(products: serializedFavoriteData?.mFavorites)
            onLoaded()
        })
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
    
    func loadImages(version: String, onLoaded: @escaping () -> Void) {
        //notify(update: DataProgressUpdate(value: 0.0, description: "Loading Images", isDone: false, shouldRender: false))
        Logger.log("loadImages with version \(version)")
        let savedImagesVersionOptional = CacheManager.getSavedImagesVersion()
        if let savedImagesVersion = savedImagesVersionOptional, savedImagesVersion == version {
            Logger.log("We already have this saved images version SAVED = \(savedImagesVersion) SERVER CONFIG = \(version)")
            onLoaded()
            return
        }
        
        let imagesPath = ServerMappingUtil.getImagesServerPath(versionNumber: version)
        mImagesRepository?.downloadAndSaveZippedImages(filePath: imagesPath, downloadImagesZipObserver: ManagedObserver(name: "downloadImagesZipObserver", manager: self), onResult: { (downloadAndSaveResult) in
            guard let isDownloadAndSaveSuccess = downloadAndSaveResult.mIsSuccess, isDownloadAndSaveSuccess == true else {
                Logger.log("DownloadAndSaveZippedImages failed!")
                self.notifyError(error: "Error downloading and saving images!")
                return
            }
            
            self.mImagesRepository?.processDownloadedImages(onResult: { (processImagesResult) in
                if let isSuccess = processImagesResult.mIsSuccess, isSuccess == true {
                    CacheManager.setSavedImagesVersion(version: version)
                }
                onLoaded()
            })
        })
    }
    
    func loadCollections(version: String, onLoaded: @escaping () -> Void) {
        let savedCollectionsVersionOptional = CacheManager.getSavedCollectionsVersion()
        if let savedCollectionsVersion = savedCollectionsVersionOptional, savedCollectionsVersion == version {
            Logger.log("We already have this saved collections version SAVED = \(savedCollectionsVersion) SERVER CONFIG = \(version)")
            mCollectionsRepository?.getProductDataFromLocalData(onResult: { (localDataResult) in
                guard let localReadResult = localDataResult.mIsSuccess, localReadResult == true, let resultData = localDataResult.mData else {
                    self.notifyError(error: "Error loading collections from local database")
                    return
                }
                let serializedProductData = self.mCollectionsRepository?.serializeProductsData(data: resultData)
                ProductManager.getInstance()?.setProducts(products: serializedProductData?.mProducts)
                onLoaded()
            })
            return
        }
        
        let collectionsPath = ServerMappingUtil.getCollectionsServerPath(versionNumber: version)
        mCollectionsRepository?.getCollectionsFromServer(filePath: collectionsPath, onResult: { (getCollectionsResult) in
            guard let isSuccessful = getCollectionsResult.mIsSuccess, isSuccessful == true, let resultData = getCollectionsResult.mData else{
                Logger.log("Get collections from server failed")
                self.notifyError(error: "Error getting collections from server")
                return
            }
            self.mCollectionsRepository?.saveProductsDataToJsonFile(data: resultData, onResult: { (saveResult) in
                guard let saveSuccess = saveResult.mIsSuccess, saveSuccess == true else {
                    self.notifyError(error: "Error saving products to local database")
                    return
                }
                
                CacheManager.setSavedCollectionsVersion(version: version)
                let serializedProductsData = self.mCollectionsRepository?.serializeProductsData(data: resultData)
                ProductManager.getInstance()?.setProducts(products: serializedProductsData?.mProducts)
                onLoaded()
            })
            
        })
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
