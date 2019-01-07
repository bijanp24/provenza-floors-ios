//
//  DealerDetailPresenter.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/6/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
class DealerDetailPresenter : DealerDetailActions {
    
    var mView : DealerDetailView?
    
    init(view: DealerDetailView) {
        mView = view
    }
    
}
