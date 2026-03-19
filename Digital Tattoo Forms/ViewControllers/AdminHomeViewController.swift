//
//  AdminHomeViewController.swift
//  Digital Tattoo Forms
//
//  Created by Lalit on 03/09/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit

class AdminHomeViewController: UIViewController {

    
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var lblBack: UILabel!
    @IBOutlet weak var btnAdminSettings: UIButton!
    @IBOutlet weak var btnAddNewArtist: UIButton!
    @IBOutlet weak var btnExistingCustomer: UIButton!
    
    
    
    let color = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.designUI()
    }
    
    @IBAction func btnExistingCustomerClicked(_ sender: UIButton) {
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "ClientListViewController") as! ClientListViewController
        SharedData.shared.currentCustomerOperation = .edit
        self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    @IBAction func btnAddNewArtistClicked(_ sender: UIButton) {
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "AddArtistViewController") as! AddArtistViewController
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func btnAdminSettingsClicked(_ sender: UIButton) {
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "AdminSettingViewController") as! AdminSettingViewController
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}

extension AdminHomeViewController {
    func designUI() {
        self.imgBack.isUserInteractionEnabled = true
        self.lblBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        self.lblBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        
        self.btnAdminSettings.layer.cornerRadius = 4
        self.btnAdminSettings.layer.borderWidth = 2.0
        self.btnAdminSettings.layer.borderColor = self.color
        self.btnAddNewArtist.layer.cornerRadius = 4
        self.btnAddNewArtist.layer.borderWidth = 2.0
        self.btnAddNewArtist.layer.borderColor = self.color
        self.btnExistingCustomer.layer.cornerRadius = 4
        self.btnExistingCustomer.layer.borderWidth = 2.0
        self.btnExistingCustomer.layer.borderColor = self.color
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
}
