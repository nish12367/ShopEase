//
//  LoginViewController.swift
//  ShopEase
//
//  Created by CU_Student17 on 16/04/26.
//

import UIKit
import Firebase
import FirebaseAuth

class LoginViewController: UIViewController {

    @IBOutlet weak var userEmail: UITextField!
    @IBOutlet weak var userPassword: UITextField!
    @IBOutlet weak var result: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func loginAuth(_ sender: UIButton) {
        
        guard let email = userEmail.text,
              let password = userPassword.text,
              !email.isEmpty,
              !password.isEmpty else {
            
            result.text = "Please enter email and password"
            result.textColor = .red
            return
        }
        
        result.text = "Logging in..."
        result.textColor = .gray
        
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] res, error in
            
            DispatchQueue.main.async {
                
                if let error = error {
                    self?.result.text = error.localizedDescription
                    self?.result.textColor = .red
                    return
                }
                
                // ✅ Success
                self?.result.text = "Login Successful ✅"
                self?.result.textColor = .systemGreen
                
                let storyboard = UIStoryboard(name: "Main", bundle: nil)
                let tabBarVC = storyboard.instantiateViewController(withIdentifier: "MainTabBarController")
                
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                   let sceneDelegate = windowScene.delegate as? SceneDelegate {
                    
                    sceneDelegate.window?.rootViewController = tabBarVC
                    sceneDelegate.window?.makeKeyAndVisible()
                }
            }
        }
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
