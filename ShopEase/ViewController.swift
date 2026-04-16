//
//  ViewController.swift
//  ShopEase
//
//  Created by CU_Student17 on 09/04/26.
//

import UIKit
import Combine

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

//        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//            self.performSegue(withIdentifier: "goToHome", sender: self)
//        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let tabBarVC = storyboard.instantiateViewController(withIdentifier: "MainLoginViewContoller")
            
            // Switch root (BEST WAY)
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,let sceneDelegate = windowScene.delegate as? SceneDelegate {
                    sceneDelegate.window?.rootViewController = tabBarVC
                    sceneDelegate.window?.makeKeyAndVisible()
            }
            
    }
    
   
    }
    
}


