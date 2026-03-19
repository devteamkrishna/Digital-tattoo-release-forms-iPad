//
//  HomeViewController.swift
//  Digital Tattoo Forms
//
//  Created by mac31 on 20/08/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import SwiftyDropbox

class HomeViewController: UIViewController {
    
    
    @IBOutlet weak var btnNewCustomer: UIButton!
    @IBOutlet weak var btnExistingCustomer: UIButton!
    @IBOutlet weak var btnAdmin: UIButton!
    @IBOutlet weak var btnWaitingList: UIButton!
    var delegate: HomeViewDelegate?
    
    let file = "BasicFile1.txt"
    let text = "The quick brown fox jumps over the lazy dog."
    
    let color = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.delegate = self
        
        self.designUI()
    }
    
    @IBAction func btnNewCustomerClicked(_ sender: UIButton) {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if adminId == 0 {
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "ServiceDetailsViewController") as! ServiceDetailsViewController
            SharedData.shared.currentCustomerOperation = .create
            self.navigationController?.pushViewController(vc, animated: true)
            //self.addDataToDropBox()
        }
        else
        {
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "PasscodeViewController") as! PasscodeViewController
            vc.isFrom = .newCustomer
            vc.delegate = self
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    @IBAction func btnExistingCustomerClicked(_ sender: UIButton) {
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "PasscodeViewController") as! PasscodeViewController
        vc.isFrom = .existingCustomer
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func btnWaitingListClicked(_ sender: UIButton) {
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "WaitingListViewController") as! WaitingListViewController
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func btnAdminClicked(_ sender: UIButton) {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if adminId == 0 {
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "AddAdminDetailsViewController") as! AddAdminDetailsViewController
            vc.delegate = self
            self.navigationController?.pushViewController(vc, animated: true)
        } else {
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "PasscodeViewController") as! PasscodeViewController
            vc.isFrom = .admin
            vc.delegate = self
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}


extension HomeViewController {
    func designUI() {
        self.btnAdmin.layer.cornerRadius = 4
        self.btnAdmin.layer.borderWidth = 2.0
        self.btnAdmin.layer.borderColor = self.color
        self.btnNewCustomer.layer.cornerRadius = 4
        self.btnNewCustomer.layer.borderWidth = 2.0
        self.btnNewCustomer.layer.borderColor = self.color
        self.btnExistingCustomer.layer.cornerRadius = 4
        self.btnExistingCustomer.layer.borderWidth = 2.0
        self.btnExistingCustomer.layer.borderColor = self.color
        self.btnWaitingList.layer.cornerRadius = 4
        self.btnWaitingList.layer.borderWidth = 2.0
        self.btnWaitingList.layer.borderColor = self.color
    }
    
    func addDataToDropBox() {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        let documentsDirectory = paths[0].appendingPathComponent(file)
        let exportFilePath = documentsDirectory
        let client = DropboxClientsManager.authorizedClient
        client?.files.upload(path: "/BasicFile1.txt", mode: .overwrite, autorename: false, clientModified: nil, mute: true,  input: exportFilePath).response(completionHandler: { (response, error) in
            if let response = response {
                print(response)
            } else if let error = error {
                print(error)
            }
        })
    }
}
extension HomeViewController: HomeViewDelegate {
    func planSelected() {
        self.navigationController?.popViewController(animated: false)
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "AdminHomeViewController") as! AdminHomeViewController
        //vc.isFrom = "AdminHome"
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    
    func signUpSuccess()
    {
        self.navigationController?.popViewController(animated: false)
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "SelectPlanViewController") as! SelectPlanViewController
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    func passcodeSuccess(isFrom: PasscodeViewController.FromViewController)
    {
        
        switch isFrom
        {
        case .admin:
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "AdminHomeViewController") as! AdminHomeViewController
            self.navigationController?.pushViewController(vc, animated: false)
            
        case .existingCustomer:
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "ClientListViewController") as! ClientListViewController
            vc.isFromHome = true
            self.navigationController?.pushViewController(vc, animated: false)
            
        case .newCustomer:
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "ServiceDetailsViewController") as! ServiceDetailsViewController
            SharedData.shared.currentCustomerOperation = .create
            self.navigationController?.pushViewController(vc, animated: false)
            
        case .waitingList:
            break
            
        }
    }
}

