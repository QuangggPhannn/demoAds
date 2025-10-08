//
//  AppDelegate.swift
//  DemoAds
//
//  Created by Phan Quang on 8/10/25.
//

import UIKit
import AdmicroAdsSDK_V2

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
           //Đây là phần thêm để có thể khởi động và cho phép SDK được chạy
           //Nhận delegate của SDK để có thể update config và truyền các thông tin cho sdk
           AdmSDK_SDKManager.shared.delegate = self
           //Có thể thêm phần này hoặc không. Đây là để debug được ads dễ dàng hơn
           AdmSDK_SDKManager.shared.enableDebugLog()
           //Thêm ở cuối cùng sau khi đã thêm các dòng trên để có thể bắt đầu với SDK
           AdmSDK_SDKManager.shared.start()
           return true
       }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
       
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
    }
}

extension AppDelegate: AdmSDK_SDKManagerDelegate {
    
    //SDK vừa thay đổi trạng thái hoạt động
    func sdkUpdateState(_ state: AdmSDK_SDKActiveState) {
        
        //Thực hiện thiết lập các thông tin cho SDK khi cần thiết
        guard AdmSDK_SDKManager.shared.shouldSetupSDKInfo() else {
            return
        }
        //Thông tin đăng kí với Admicro
        let userInfo = AdmSDK_SDKUserInfo(name: "A B C", email: "avc@gmail.com", phone: "+84123456789", address: "123123, 123123, 123123")
        //Các config cần thiết để có thể chạy SDK (đây hiện tại đang là những thông tin để có thể test được))
        let sdkInfoConfig = AdmSDK_SDKInfoConfig(appID: "670519688",
                                                 isAdmicroApp: true,
                                                 deviceID: "7B3CD314-86DE-4E8A-B904-ECC84CEC5BBD",
                                                 userID: nil,
                                                 accessToken: nil,
                                                 userInfo: userInfo,
                                                 keychain: nil,
                                                 showCustomBrowserType: .bottomToTop,
                                                 shareBrowserGameBaseURL: nil)
        
        AdmSDK_SDKManager.shared.setupInfoConfig(sdkInfoConfig)
        //Thêm cái thông tin về welcome ads
        let topLogoInfo = AdmSDK_WelcomeAdsLogoInfoModel(image: UIImage(named: "icon_top_logo")!,
                                                         animationScale: 0.28)
        let bottomLogoInfo = AdmSDK_WelcomeAdsLogoInfoModel(image: UIImage(named: "icon_text_logo")!,
                                                            animationScale: 0.46)
        let customUI = AdmSDK_WelcomeAdsCustomUIInfoModel(introViewBGColor: UIColor.white,
                                                          bottomBarViewBGColor: UIColor.white,
                                                          countdownPrefixColor: UIColor.gray,
                                                          countdownColor: UIColor.black,
                                                          buttonCloseAdsType: .black)
        let welcomeConfig = AdmSDK_WelcomeAdsLogoConfigModel(requestTimeOut: 0.7,
                                                             topLogoInfo: topLogoInfo,
                                                             bottomLogoInfo: bottomLogoInfo,
                                                             animationOptions: .curveEaseInOut,
                                                             animateDuration: 1,
                                                             animateDelay: 1,
                                                             customUIInfo: customUI)
       AdmSDK_SDKManager.shared.setupConfigWelcome(welcomeConfig)
    }
    
    //SDK vừa cập nhật lại Block SDK Config
    func sdkUpdateBlockSDKConfig() { }
    
    //SDK vừa cập nhật lại Remote Config
    func sdkUpdateConfig() { }
}

