//
//  DemoVC.swift
//  DemoAds
//
//  Created by Phan Quang on 8/10/25.
//

import UIKit
import AdmicroAdsSDK_V2

final class DemoVC: UIViewController {
    
    @IBOutlet private weak var adslotContainer: UIView!
    @IBOutlet private weak var adslotHeightConstraint: NSLayoutConstraint!
    
    //Liên hệ bên admicro
    let adslot: Int = 0
    
    var vcHandler: AdmSDK_StableViewHandler?
    var rID = UUID().uuidString
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let constraints = [adslotHeightConstraint]
        constraints.forEach({
            // Nên để chiều cao mặc định bằng 0
            $0?.constant = 0
            // Định danh height constraint
            $0?.identifier = AdmSDK_SDKManager.shared.getHeightConstraintIdentifier()
        })
        
        //Liên hệ bên admicro để có các thông tin param
        self.vcHandler = AdmSDK_SDKManager.shared.requestAds(adslots: [adslot],
                                                             rID: rID,
                                                             postURLStr: "",
                                                             channel: "",
                                                             channelCha: "",
                                                             tag: "",
                                                             isdetail: "",
                                                             urlType: .detail,
                                                             viewController: self,
                                                             stableView: self.view)
        
        self.vcHandler?.delegate = self
        
        self.vcHandler?.getAds(adslot: adslot, rID: rID, containerView: adslotContainer)
    }
    
    override func viewDidLayoutSubviews() {
        vcHandler?.adsHandlerLayoutSubviews()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        vcHandler?.viewIsVisible()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        vcHandler?.viewIsInvisible()
    }
    
}

extension DemoVC: AdmSDK_BaseViewHandlerDelegate {
    
}
