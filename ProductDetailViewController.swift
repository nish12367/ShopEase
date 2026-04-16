//
//  ProductDetailViewController.swift
//  ShopEase
//
//  Created by CU_Student17 on 16/04/26.
//
import UIKit

class ProductDetailViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func addToCartTapped(_ sender: UIButton) {
        
        let alert = UIAlertController(title: "Success", message: "Item added to cart!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

