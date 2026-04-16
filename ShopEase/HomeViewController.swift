//
//  HomeViewController.swift
//  ShopEase
//
//  Created by CU_Student17 on 10/04/26.
//
import UIKit

class HomeViewController: UIViewController {

    // MARK: - Category Buttons
    @IBOutlet weak var menButton: UIButton!
    @IBOutlet weak var womenButton: UIButton!
    @IBOutlet weak var shoesButton: UIButton!
    @IBOutlet weak var accessoriesButton: UIButton!
    
    // MARK: - Product Cards
    @IBOutlet weak var firstProductCard: UIView!
    @IBOutlet weak var secondProductCard: UIView!
    @IBOutlet weak var thirdProductCard: UIView!
    
    // MARK: - View Buttons
    @IBOutlet weak var firstViewButton: UIButton!
    @IBOutlet weak var secondViewButton: UIButton!
    @IBOutlet weak var thirdViewButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        styleCategoryButtons()
        styleCards()
        styleButtons()
    }

    // MARK: - Styling Functions
    
    func styleCategoryButtons() {
        let buttons = [menButton, womenButton, shoesButton, accessoriesButton]
        
        for button in buttons {
            button?.backgroundColor = .black
            button?.setTitleColor(.white, for: .normal)
            button?.layer.cornerRadius = 10
        }
    }

    func styleCards() {
        let cards = [firstProductCard, secondProductCard, thirdProductCard]
        
        for card in cards {
            card?.layer.cornerRadius = 16
            card?.layer.shadowColor = UIColor.black.cgColor
            card?.layer.shadowOpacity = 0.1
            card?.layer.shadowOffset = CGSize(width: 0, height: 3)
            card?.layer.shadowRadius = 6
        }
    }

    func styleButtons() {
        let buttons = [firstViewButton, secondViewButton, thirdViewButton]
        
        for button in buttons {
            button?.layer.cornerRadius = 10
        }
    }
}
