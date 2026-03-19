//
//  SigninViewController.swift
//  Digital Tattoo Forms
//
//  Created by Lalit on 24/08/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import Toast_Swift
import SwiftyDropbox

protocol PassSignImage {
    func signImage(image: UIImage)
}

var passData: PassSignImage?
class SigninViewController: UIViewController {
    
    @IBOutlet weak var viewContainsSignatureImage: UIView!
    @IBOutlet weak var signatureImage: UIImageView!
    @IBOutlet weak var imgBackToHome: UIImageView!
    @IBOutlet weak var btnSignin: UIButton!
    @IBOutlet weak var btnCheckUncheck: UIButton!
    @IBOutlet weak var lblSign: UILabel!
    @IBOutlet weak var lblTerms: UILabel!
    
    
    var artistId = ""
    var tattooArtistName = ""
    var location = ""
    var tattooDescription = ""
    var type = ""
    var price = ""
    var idProofImage = UIImage()
    var Name = ""
    var address = ""
    var dob = ""
    var phoneNumber = ""
    var gender = ""
    var terms = false
    var style = ToastStyle()
    var isSignCompleted = false
    
    let color = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    
    var text = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        passData = self
        setupText()
        self.lblSign.isHidden = false
        self.designUI()
    }
    
    func setupText(){
        let businessName = (UserModel().getUserData() ?? UserModel()).shopName
        text = "I am at least 18 years old, I do not have a heart condition. I do not have epilepsy. I do not have  hepatitis A,B or C. I am currently not under the influence of any drugs or alcohol. I am not pregnant.\n\nTo the best of my knowledge i do not have any physical, mental or medial impairment or disability which might effect me well being as a direct result of my decision to have a tattoo or body piercing related service performed at this time at \(businessName).\n\nI agree to follow all aftercare instructions concerning the care of my tattoo or piercing during the healing process and I agree that any touch up work due to my negligence will be done at may own expense.\nBeing of sound mind and body, I hereby release and and all persons representing \(businessName) from any and all responsibility.\n\nI agree not to sue \(businessName) in connection with any damages, claims, demands, rights or any other cause of action whatsoever as a result of personal injury/damages to or death of a person or ones self resulting in my decision to have a tattoo or body piercing related service performed my \(businessName).\n\nI agree that for myself, my hers or any assigned legal representatives to hold \(businessName) responsible for any /all damages, cause of actions, claims, judgments. Cost of litigation attorneys fees or any and all costs and expenses which could arise from my decision to have a tattoo/piercing related services performed  by \(businessName).\n\nI represent and warrant to \(businessName) the following information is true and correct. LEGAL AGE\n\nMinors may receive body piercings with proof of legal guardian approval with proper paperwork and identification."
    }
    
    @IBAction func btnCheckUncheckClicked(_ sender: UIButton) {
        if self.btnCheckUncheck.image(for: UIControl.State()) == UIImage.init(named: "ic_uncheck") {
            self.terms = true
            self.btnCheckUncheck.setImage(UIImage.init(named: "item"), for: UIControl.State())
        } else {
            self.terms = false
            self.btnCheckUncheck.setImage(UIImage.init(named: "ic_uncheck"), for: UIControl.State())
        }
    }
    
    @IBAction func btnSigninClicked(_ sender: UIButton) {
        self.view.isUserInteractionEnabled = false
        if self.terms == false {
            self.view.makeToast("Please accept our terms", duration: 3.0, position: .bottom, style: self.style)
        } else if self.signatureImage.image == nil {
            self.view.makeToast("Please sign above", duration: 3.0, position: .bottom, style: style)
        } else {
            SharedData.shared.currentCustomer.sigImage = self.signatureImage.image
            
            let vc = WebViewController()
            vc.model = SharedData.shared.currentCustomer
            
            if SharedData.shared.currentCustomerOperation == .create {
                let email = SharedData.shared.currentCustomer.email
                let phone = SharedData.shared.currentCustomer.phone
                let artistName = SharedData.shared.currentCustomer.tattooArtistName
                
                if DropboxClientsManager.authorizedClient != nil {
                    DropboxManager.shared.sync(email: email)
                    DropboxManager.shared.syncArtistBased(phone: phone, artistName: artistName)
                    DropboxManager.shared.syncArtistBased(email: email, artistName: artistName)
                    vc.delegate = self
                    present(vc, animated: false)
                } else {
                    vc.delegate = self
                    present(vc, animated: false)
                }
            } else {
                self.addNewCustomer()
            }
        }
        self.view.isUserInteractionEnabled = true
    }
    
}

extension SigninViewController: WebViewDelegate {
    func onClose() {
        self.addNewCustomer()
    }
}

extension SigninViewController {
    func designUI() {
        self.signatureImage.isUserInteractionEnabled = true
        self.signatureImage.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleSignClick)))
        self.lblSign.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleSignClick)))
        
        self.style.messageColor = UIColor.white
        self.style.messageFont = UIFont.init(name: "Poppins-Medium", size: 25) ?? UIFont.systemFont(ofSize: 25)
        
        self.btnSignin.layer.cornerRadius = 4
        self.btnSignin.layer.borderWidth = 2.0
        self.btnSignin.layer.borderColor = self.color
        self.lblSign.isUserInteractionEnabled = true
        
        self.viewContainsSignatureImage.layer.cornerRadius = 8
        self.viewContainsSignatureImage.layer.borderWidth = 3.0
        self.viewContainsSignatureImage.layer.borderColor = self.color
        self.btnCheckUncheck.setImage(UIImage.init(named: "ic_uncheck"), for: UIControl.State())
        
        
        self.imgBackToHome.isUserInteractionEnabled = true
        self.imgBackToHome.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        self.lblTerms.text = self.text
//        DispatchQueue.main.async {
//            self.signatureView.delegate = self
//        }
        
    }
    
    @objc func handleSignClick() {
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "SignatureViewController") as! SignatureViewController
        vc.modalPresentationStyle = .overFullScreen
        self.present(vc, animated: true, completion: nil)
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
}

//extension SigninViewController: SwiftSignatureViewDelegate {
//    func swiftSignatureViewDidTapInside(_ view: ISignatureView) {
//        self.isSignCompleted = true
//    }
//
//    func swiftSignatureViewDidPanInside(_ view: ISignatureView, _ pan: UIPanGestureRecognizer) {
//        self.isSignCompleted = true
//    }
//
//
//
//
//}

//MARk:- CUSTOM DELEGATE
extension SigninViewController: PassSignImage {
    func signImage(image: UIImage) {
        self.lblSign.isHidden = true
        self.signatureImage.image = image
    }
}

extension SigninViewController {
    func addNewCustomer() {
        if WSManager.isConnectedToInternet() {
            //Add one more param "gimage"
            
            self.navigationController?.view.makeToastActivity(.center)
            self.view.isUserInteractionEnabled = false
            let params = SharedData.shared.currentCustomer.dictForAPI()
            
            /*let params:[String: AnyObject] = ["tattooArtistId": self.artistId as AnyObject,
             "name": self.Name as AnyObject,
             "location": self.location as AnyObject,
             "tattooDescription": self.tattooDescription as AnyObject,
             "type": self.type as AnyObject,
             "price": self.price as AnyObject,
             "address": self.address as AnyObject,
             "DOB": self.dob as AnyObject,
             "phone": self.phoneNumber as AnyObject,
             "gender": self.gender as AnyObject,
             "illness": self.arrIlness as AnyObject,
             "hours": "" as AnyObject]
             */
            print(params)
            let user = SharedData.shared.currentCustomer
            //            let data = self.idProofImage.jpegData(compressionQuality: 0.6)
            //            let signData = self.signatureImage.jpegData(compressionQuality: 0.6)
            let idProof = user.idImage?.jpegData(compressionQuality: 0.6)
            let signData = user.sigImage?.jpegData(compressionQuality: 0.6)
            let gImage = user.gImage?.jpegData(compressionQuality: 0.6)
            let isEditing = SharedData.shared.currentCustomerOperation == .edit
            
            WSManager.wsCallAddEditCustomer(requestParams: params, imageData: idProof, signatureData: signData, gImage: gImage, isEdit: isEditing, success: { (isSuccess, message) in
                if isSuccess {
                    self.navigationController?.view.hideToastActivity()
                    self.view.isUserInteractionEnabled = true
                    let alert = UIAlertController.init(title: "Alert", message: "Customer details has been successfully saved.", preferredStyle: .alert)
                    let action = UIAlertAction.init(title: "OK", style: .default) { (action) in
                        for controller in self.navigationController!.viewControllers as Array {
                            if controller.isKind(of: HomeViewController.self) {
                                self.navigationController!.popToViewController(controller, animated: true)
                                break
                            }
                        }
                    }
                    alert.addAction(action)
                    self.present(alert, animated: true, completion: nil)
                } else {
                    self.navigationController?.view.hideToastActivity()
                    self.view.isUserInteractionEnabled = true
                    self.view.makeToast(message, duration: 3.0, position: .bottom, style: self.style)
                    print("error")
                }
            }) { (error) in
                self.navigationController?.view.hideToastActivity()
                self.view.isUserInteractionEnabled = true
                print(error.localizedDescription)
                self.view.makeToast(error.localizedDescription, duration: 3.0, position: .bottom, style: self.style)
            }
        } else {
            self.view.makeToast("No Internet Connection.", duration: 3.0, position: .bottom, style: style)
        }
    }
}
