//
//  SplashPresenter.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class SplashPresenter : SplashActions, DataProgressUpdateListener {
    
    var mView: SplashView?
    var mConfigRepository: ConfigRepository?
    var mDealerRepository: DealerRepository?
    var mImagesRepository: ImageRepository?
    var mCollectionsRepository: CollectionsRepository?
    var mHomepageRepository: HomepageRepository?
    
    init(view: SplashView) {
        mView = view
        DataManager.getInstance()?.addListener(listener: self)
        /*mConfigRepository = ConfigRepository()
        mDealerRepository = DealerRepository()
        mImagesRepository = ImageRepository()
        mCollectionsRepository = CollectionsRepository()
        mHomepageRepository = HomepageRepository()*/
    }
    
    func onDataProgressUpdated(dataProgressUpdate: DataProgressUpdate?) {
        guard let update = dataProgressUpdate else {
            return
        }
        
        if let description = update.mDescription {
            self.mView?.renderProgressDescription(description: description)
        }
        
        if let value = update.mValue, let shouldRender = update.mShouldRender, shouldRender == true {
            self.mView?.renderProgressValue(value: value)
        }
    }
    
    func onDataLoadComplete() {
        self.mView?.onDataLoaded()
    }
    
    func onDataProgressError(error: String) {
        Logger.log("Data progress error! \(error)")
        guard let dataManager = DataManager.getInstance() else {
            return
        }
        
        if (dataManager.hasStableLocalData()) {
            dataManager.loadAllLocalDataIntoMemory(onLoaded: {
                self.mView?.onDataLoaded()
            }, onError: {
                Logger.log("Encountered error while trying to load all local data into memory")
                self.mView?.onDataErrorNeedToBlockUser()
            })
            
        } else {
            self.mView?.onDataErrorNeedToBlockUser()
        }
    }
    
    func initData() {
        DataManager.getInstance()?.initData()
    }
    /*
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
    }
     */
    /*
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
    */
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
    /*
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
    */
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
