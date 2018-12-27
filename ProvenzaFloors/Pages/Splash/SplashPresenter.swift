//
//  SplashPresenter.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class SplashPresenter : SplashActions {
    
    var mView: SplashView?
    var mConfigRepository: ConfigRepository?
    var mDealerRepository: DealerRepository?
    var mImagesRepository: ImageRepository?
    var mCollectionsRepository: CollectionsRepository?
    var mHomepageRepository: HomepageRepository?
    
    init(view: SplashView) {
        mView = view
        mConfigRepository = ConfigRepository()
        mDealerRepository = DealerRepository()
        mImagesRepository = ImageRepository()
        mCollectionsRepository = CollectionsRepository()
        mHomepageRepository = HomepageRepository()
    }
    
    func initData() {
        Logger.log("initData")
        AuthManager.getInstance()?.login(onSuccess: {
            self.mConfigRepository?.getConfigFromServer(onSuccess: { (configOptional) in
                if let config = configOptional {
                    self.loadAppUsingConfig(config: config)
                }
            }, onError: {
                Logger.log("Failed to get config from server!")
            })
        }, onFailure: {
            Logger.log("Failed to login!")
        })
    }
    
    func loadAppUsingConfig(config: Config) {
        Logger.log("loadAppUsingConfig!")
        guard let homePageImagesVersion = config.mHomePageImagesVersion else {
            return
        }
        
        loadHomePageImages(version: homePageImagesVersion, onLoaded: {() in
            guard let homePageVersion = config.mHomePageVersion else {
                return
            }
            
            self.loadHomepage(version: homePageVersion, onLoaded: {() in
                DebugUtil.printImagesDirectory()
                self.mView?.onDataLoaded()
            })
        })
        
        
        /*loadDealers(version: dealersVersion, onLoaded: { () in
            guard let imagesVersion = config.mImagesVersion else {
                return
            }
            
            self.loadImages(version: imagesVersion, onLoaded: { () in
                guard let collectionsVersion = config.mCollectionsVersion else {
                    return
                }
                
                self.loadCollections(version: collectionsVersion)
            })
        })*/
    }
    
    func loadHomePageImages(version: String, onLoaded: @escaping () -> Void) {
        Logger.log("loadHomepageImages with version \(version)")
        let savedHomepageImagesVersionOptional = CacheManager.getSavedHomepageImagesVersion()
        if let savedHomepageImagesVersion = savedHomepageImagesVersionOptional, savedHomepageImagesVersion == version {
            Logger.log("We already have this saved homepage images version SAVED = \(savedHomepageImagesVersion) SERVER CONFIG = \(version)")
            onLoaded()
            return
        }
        
        let homePageImagesPath = ServerMappingUtil.getHomepageImagesServerPath(versionNumber: version)
        mHomepageRepository?.downloadAndSaveZippedHomepageImages(filePath: homePageImagesPath) { (downloadAndSaveResult) in
            guard let isDownloadAndSaveSuccess = downloadAndSaveResult.mIsSuccess, isDownloadAndSaveSuccess == true else {
                Logger.log("DownloadAndSaveZippedHomepageImages failed!")
                return
            }
            
            self.mHomepageRepository?.processDownloadedHomepageImages(onResult: { (processHomePageImagesResult) in
                if let isSuccess = processHomePageImagesResult.mIsSuccess, isSuccess == true {
                    CacheManager.setSavedHomepageImagesVersion(version: version)
                    onLoaded()
                }
            })
        }
    }
    
    func loadHomepage(version: String, onLoaded: @escaping () -> Void) {
        Logger.log("loadHomepage with version \(version)")
        let homePagePath = ServerMappingUtil.getHomepageServerPath(versionNumber: version)
        mHomepageRepository?.getHomepageFromServer(filePath: homePagePath, onResult: { (homePageResult) in
            if let homePageData = homePageResult.mData {
                let homePageObject = self.mHomepageRepository?.serializeHomepageToMemory(data: homePageData)
                HomepageManager.getInstance()?.setHomepage(homepage: homePageObject)
                onLoaded()
            }
        })
        
    }
    
    func loadImages(version: String, onLoaded: @escaping () -> Void) {
        Logger.log("loadImages with version \(version)")
        let savedImagesVersionOptional = CacheManager.getSavedImagesVersion()
        if let savedImagesVersion = savedImagesVersionOptional, savedImagesVersion == version {
            Logger.log("We already have this saved images version SAVED = \(savedImagesVersion) SERVER CONFIG = \(version)")
            onLoaded()
            return
        }
        
        let imagesPath = ServerMappingUtil.getImagesServerPath(versionNumber: version)
        mImagesRepository?.downloadAndSaveZippedImages(filePath: imagesPath, onResult: { (downloadAndSaveResult) in
            guard let isDownloadAndSaveSuccess = downloadAndSaveResult.mIsSuccess, isDownloadAndSaveSuccess == true else {
                Logger.log("DownloadAndSaveZippedImages failed!")
                return
            }
            
            self.mImagesRepository?.processDownloadedImages(onResult: { (processImagesResult) in
                if let isSuccess = processImagesResult.mIsSuccess, isSuccess == true {
                    CacheManager.setSavedImagesVersion(version: version)
                }
            })
            
            onLoaded()
        })
    }
    
    func loadDealers(version: String, onLoaded: @escaping () -> Void) {
        Logger.log("loadDealers with version \(version)")
        let savedDealersVersionOptional = CacheManager.getSavedDealersVersion()
        if let savedDealersVersion = savedDealersVersionOptional, savedDealersVersion == version {
            Logger.log("We already have this saved dealer version SAVED = \(savedDealersVersion) SERVER CONFIG = \(version)")
            onLoaded()
            return
        }
        
        let dealersPath = ServerMappingUtil.getDealersServerPath(versionNumber: version)
        mDealerRepository?.getDealersFromServer(filePath: dealersPath, onResult: { (result) in
            guard let resultSuccess = result.mIsSuccess, let resultData = result.mData else {
                return
            }
            
            CacheManager.setSavedDealersVersion(version: version)
            DealerManager.getInstance()?.setDealers(dealers: resultData.mDealers)
            onLoaded()
        })
    }
    
    func loadCollections(version: String) {
        let savedCollectionsVersionOptional = CacheManager.getSavedCollectionsVersion()
        if let savedCollectionsVersion = savedCollectionsVersionOptional, savedCollectionsVersion == version {
            Logger.log("We already have this saved collections version SAVED = \(savedCollectionsVersion) SERVER CONFIG = \(version)")
            return
        }
        
        let collectionsPath = ServerMappingUtil.getCollectionsServerPath(versionNumber: version)
        mCollectionsRepository?.getCollectionsFromServer(filePath: collectionsPath, onResult: { (getCollectionsResult) in
            guard let isSuccessful = getCollectionsResult.mIsSuccess, isSuccessful == true else{
                Logger.log("Get collections from server failed")
                return
            }
            
            
        })
    }
    
}
