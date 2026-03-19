//
//  ClientDetailsViewController.swift
//  Digital Tattoo Forms
//
//  Created by Lalit on 03/09/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit

class ClientDetailsViewController: UIViewController {
    
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var lblDOB: UILabel!
    @IBOutlet weak var lblContact: UILabel!
    @IBOutlet weak var lblGender: UILabel!
    @IBOutlet weak var lblService: UILabel!
    @IBOutlet weak var lblServiceDetails: UILabel!

    var model = CustomerModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.designUI()
    }
    
    @IBAction func viewPdfClicked(_ sender: UIButton) {
        let vc = WebViewController()
        vc.model = model
        vc.delegate = self
        vc.isDismiss = false
        self.navigationController?.pushViewController(vc, animated: true)
        //present(vc, animated: false)
    }
}

extension ClientDetailsViewController: WebViewDelegate {
    func onClose() {
        //self.addNewCustomer()
    }
}

extension ClientDetailsViewController {
    func designUI() {
        self.imgBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        
        lblName.text = model.name
        lblAddress.text = model.address
        lblDOB.text = model.dob
        lblGender.text = model.gender
        lblService.text = model.type
        lblServiceDetails.text = model.tattooDescription
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
}
