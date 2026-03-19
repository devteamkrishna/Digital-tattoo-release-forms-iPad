//
//  ServiceDetailsViewController.swift
//  Digital Tattoo Forms
//
//  Created by mac31 on 20/08/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import DropDown
import Toast_Swift

class ServiceDetailsViewController: UIViewController {

    @IBOutlet weak var lblTattooArtist: UILabel!
    @IBOutlet weak var txtLocation: UITextField!
    @IBOutlet weak var txtDescription: UITextField!
    @IBOutlet weak var viewTattoo: UIView!
    @IBOutlet weak var viewPiercing: UIView!
    @IBOutlet weak var txtPrice: UITextField!
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var imgBackToHome: UIImageView!
    @IBOutlet weak var lblTattoo: UILabel!
    @IBOutlet weak var imgTattoo: UIImageView!
    @IBOutlet weak var btnTattoo: UIButton!
    @IBOutlet weak var lblPiercing: UILabel!
    @IBOutlet weak var imgPiercing: UIImageView!
    @IBOutlet weak var btnPiercing: UIButton!
    @IBOutlet weak var txtHours: UITextField!
    
    var style = ToastStyle()
    var type = "Tattoo"
    var artistId = ""
    var artistDropDown = DropDown()
    var arrArtistName = [String]()
    var arrArtistIds = [String]()
    var color = UIColor.init(red: 190, green: 186, blue: 194, alpha: 1).cgColor
    let borderColor = UIColor.init(red: 62/255.0, green: 70/255.0, blue: 86/255.0, alpha: 1).cgColor
    var sunbmitBtnColor = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.fetchArtistList()
        self.designUI()
    }
    
    @IBAction func btnTattooClicked(_ sender: UIButton) {
        self.type = "Tattoo"
        self.imgPiercing.image = UIImage.init(named: "disablecross")
        self.imgTattoo.image = UIImage.init(named: "enablecheck")
    }
    
    @IBAction func btnSubmitClicked(_ sender: UIButton) {
        self.view.endEditing(true)
        if self.lblTattooArtist.text == "     Tattoo Artist" {
            self.view.makeToast("Please select Tattoo Artist", duration: 3.0, position: .bottom, style: style)
        } else if self.txtLocation.text?.isEmpty == true {
            self.view.makeToast("Please enter location", duration: 3.0, position: .bottom, style: style)
        } else if self.txtDescription.text?.isEmpty == true {
            self.view.makeToast("Please enter description", duration: 3.0, position: .bottom, style: style)
        } else if self.txtPrice.text?.isEmpty == true {
            self.view.makeToast("Please enter price", duration: 3.0, position: .bottom, style: style)
        }else if self.txtHours.text!.isEmpty{
            self.view.makeToast("Please enter estimated hours", duration: 3.0, position: .bottom, style: style)
        }else {
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "UploadIDViewController") as! UploadIDViewController
            let user = SharedData.shared.currentCustomer
            user.tattooArtistId = self.artistId
            user.tattooArtistName = lblTattooArtist.text ?? ""
            user.location = txtLocation.text ?? ""
            user.tattooDescription = txtDescription.text ?? ""
            user.type = type
            user.price = txtPrice.text ?? ""
            user.hours = txtHours.text ?? ""
            SharedData.shared.currentCustomer = user
            /*
            vc.artistId = self.artistId
            vc.tattooArtistName = self.lblTattooArtist.text ?? ""
            vc.location = self.txtLocation.text ?? ""
            vc.tattooDescription = self.txtDescription.text ?? ""
            vc.type = self.type
            vc.price = self.txtPrice.text ?? ""
            */
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    @IBAction func btnPiercingClicked(_ sender: UIButton) {
         self.type = "Piercing"
        self.imgPiercing.image = UIImage.init(named: "enablecheck")
        self.imgTattoo.image = UIImage.init(named: "disablecross")
    }
    
    func setupData(){
        if SharedData.shared.currentCustomerOperation == .edit{
            let user = SharedData.shared.currentCustomer
            if user.type == "Tattoo"{
                btnTattoo.sendActions(for: .touchUpInside)
            }else{
                btnPiercing.sendActions(for: .touchUpInside)
            }
            if let index = arrArtistIds.firstIndex(of: user.tattooArtistId){
                lblTattooArtist.text = "    \(arrArtistName[index])"
            }
            txtLocation.text = user.location
            txtDescription.text = user.tattooDescription
            txtPrice.text = user.price
            txtHours.text = user.hours
        }
    }
    
}

extension ServiceDetailsViewController {
    func designUI() {
        self.style.messageColor = UIColor.white
        self.style.messageFont = UIFont.init(name: "Poppins-Medium", size: 25) ?? UIFont.systemFont(ofSize: 25)
        
        self.lblTattooArtist.layer.borderColor = borderColor
        self.lblTattooArtist.layer.borderWidth = 0.5
        self.txtLocation.layer.borderColor = borderColor
        self.txtLocation.layer.borderWidth = 0.5
        self.txtDescription.layer.borderColor = borderColor
        self.txtDescription.layer.borderWidth = 0.5
        self.txtPrice.layer.borderColor = borderColor
        self.txtPrice.layer.borderWidth = 0.5
        self.txtHours.layer.borderColor = borderColor
        self.txtHours.layer.borderWidth = 0.5
        
        self.viewTattoo.layer.borderColor = borderColor
        self.viewTattoo.layer.borderWidth = 0.5
        self.viewPiercing.layer.borderColor = borderColor
        self.viewPiercing.layer.borderWidth = 0.5
        self.btnSubmit.layer.borderColor = sunbmitBtnColor
        self.btnSubmit.layer.cornerRadius = 4.0
        self.btnSubmit.layer.borderWidth = 2.0
        
        
        let paddingViewLocation = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtLocation.frame.height))
        self.txtLocation.leftView = paddingViewLocation
        self.txtLocation.leftViewMode = .always
        let paddingViewDesc = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtDescription.frame.height))
        self.txtDescription.leftView = paddingViewDesc
        self.txtDescription.leftViewMode = .always
        let paddingViewPrice = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtPrice.frame.height))
        self.txtPrice.leftView = paddingViewPrice
        self.txtPrice.leftViewMode = .always
        
        
        let paddingViewHours = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtHours.frame.height))
        self.txtHours.leftView = paddingViewHours
        self.txtHours.leftViewMode = .always
        
        self.imgBackToHome.isUserInteractionEnabled = true
        self.imgBackToHome.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        
        self.imgPiercing.image = UIImage.init(named: "disablecross")
        self.imgTattoo.image = UIImage.init(named: "enablecheck")
        
        self.view.isUserInteractionEnabled = true
        self.view.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleViewClick)))
        
        self.createDropDown()
        self.lblTattooArtist.isUserInteractionEnabled = true
        self.lblTattooArtist.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleLblShowArtistListClick)))
    }
    
    @objc func handleLblShowArtistListClick() {
        if self.arrArtistName.count < 1 {
            self.view.makeToast("No Tattoo Artist available.", duration: 3.0, position: .bottom, style: style)
        } else {
            self.artistDropDown.show()
        }
        
    }
    
    func createDropDown() {
        DropDown.appearance().textColor = UIColor.black
        DropDown.appearance().textFont = UIFont.init(name: "Poppins-Medium", size: 30) ?? UIFont.boldSystemFont(ofSize: 30)
        
        DropDown.appearance().backgroundColor = UIColor.lightGray
        DropDown.appearance().cellHeight = 60
    }
    
    @objc func handleViewClick() {
        DispatchQueue.main.async {
            self.view.endEditing(true)
        }
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
}


//MARK:- API CALL
extension ServiceDetailsViewController {
    func fetchArtistList() {
        
        if WSManager.isConnectedToInternet() {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["adminid": UserDefaults.standard.integer(forKey: "adminId") as AnyObject]
            print(params)
            WSManager.wsCallFetchArtistList(params, success: { (response, message) in
                self.navigationController?.view.hideToastActivity()
                for i in 0..<response.count {
                    let dict = response[i]
                    if let id = dict["tattooArtistId"] as? String{
                       print("id \(id)")
                        self.arrArtistIds.append("\(id)")
                    }
                    if let artistName = dict["artistName"] as? String {
                        print(artistName)
                        self.arrArtistName.append(artistName)
                    }
                }
                self.setupData()
                
                self.artistDropDown.anchorView = self.lblTattooArtist
                self.artistDropDown.dataSource = self.arrArtistName
                self.artistDropDown.selectionAction = { [unowned self] (index: Int, item: String) in
                    self.lblTattooArtist.text = "    \(item)"
                    self.artistId = self.arrArtistIds[index]
                    SharedData.shared.currentCustomer.tattooArtistId = self.arrArtistIds[index]
                }
            }) { (error) in
                self.navigationController?.view.hideToastActivity()
                print(error.localizedDescription)
            }
        }
        else
        {
            self.navigationController?.view.hideToastActivity()
        }
    }
}
