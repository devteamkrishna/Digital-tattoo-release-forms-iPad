//
//  UploadIDViewController.swift
//  Digital Tattoo Forms
//
//  Created by mac31 on 20/08/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import ALCameraViewController

class UploadIDViewController: UIViewController {
    
    
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var btnRetake: UIButton!
    @IBOutlet weak var btnUploadImage: UIButton!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var lblBack: UILabel!
    @IBOutlet weak var btnUploadParentID: UIButton!
    @IBOutlet weak var imgParentID: UIImageView!
    
    var tattooArtistName = ""
    var location = ""
    var tattooDescription = ""
    var type = ""
    var price = ""
    var artistId = ""
    
    
    let color = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    
    var minimumSize: CGSize = CGSize(width: 60, height: 60)
    
    var croppingParameters: CroppingParameters {
        return CroppingParameters(isEnabled: true, allowResizing: true, allowMoving: true, minimumSize: minimumSize)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.imageView.contentMode = .scaleAspectFill
        self.designUI()
        setupData()
    }
    
    func setupData(){
        if SharedData.shared.currentCustomerOperation == .edit{
            let user = SharedData.shared.currentCustomer
            if !user.idProofImage.isEmpty{
                imageView.loadImage(string: user.idProofImage)
                self.imageView.isHidden = false
                self.btnSubmit.isHidden = false
                self.btnRetake.isHidden = false
            }
            if !user.gimage.isEmpty{
                imgParentID.loadImage(string: user.gimage)
                self.imgParentID.isHidden = false
                self.btnSubmit.isHidden = false
                self.btnRetake.isHidden = false
            }
            
        }
    }
    
    
    @IBAction func btnUploadIdProoffClicked(_ sender: UIButton) {
        Helper.showActionAlert(onVC: self, onTakePhoto: {
            let cameraViewController = CameraViewController(croppingParameters: self.croppingParameters, allowsLibraryAccess: true) { [weak self] image, asset in
                self?.imageView.isHidden = false
                self?.btnSubmit.isHidden = false
                self?.btnRetake.isHidden = false
                self?.imageView.image = image
                self?.dismiss(animated: true, completion: nil)
            }
            
            self.present(cameraViewController, animated: true, completion: nil)
        }) {
            let libraryViewController = CameraViewController.imagePickerViewController(croppingParameters: self.croppingParameters) { [weak self] image, asset in
                self?.imageView.isHidden = false
                self?.btnSubmit.isHidden = false
                self?.btnRetake.isHidden = false
                self?.imageView.image = image
                self?.dismiss(animated: true, completion: nil)
            }
            
            self.present(libraryViewController, animated: true, completion: nil)
        }
        
        
    }
    
    
    @IBAction func btnSubmitClicked(_ sender: UIButton) {
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "NewUserViewController") as! NewUserViewController
        /*vc.tattooArtistName = self.tattooArtistName
        vc.location = self.location
        vc.tattooDescription = self.tattooDescription
        vc.type = self.type
        vc.price = self.price
        vc.artistId = self.artistId
        vc.idProofImage = self.imageView.image ?? UIImage()*/
        SharedData.shared.currentCustomer.idImage = imageView.image
        SharedData.shared.currentCustomer.gImage = imgParentID.image
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func btnUploadParentIDClicked(_ sender: UIButton) {
        Helper.showActionAlert(onVC: self, onTakePhoto: {
            let cameraViewController = CameraViewController(croppingParameters: self.croppingParameters, allowsLibraryAccess: true) { [weak self] image, asset in
                self?.imgParentID.isHidden = false
                //self?.btnSubmit.isHidden = false
                //self?.btnRetake.isHidden = false
                self?.imgParentID.image = image
                self?.dismiss(animated: true, completion: nil)
            }
            
            self.present(cameraViewController, animated: true, completion: nil)
        }) {
            let libraryViewController = CameraViewController.imagePickerViewController(croppingParameters: self.croppingParameters) { [weak self] image, asset in
                self?.imgParentID.isHidden = false
                //self?.btnSubmit.isHidden = false
               // self?.btnRetake.isHidden = false
                self?.imgParentID.image = image
                self?.dismiss(animated: true, completion: nil)
            }
            
            self.present(libraryViewController, animated: true, completion: nil)
        }
        
    }
    
    
    
    @IBAction func btnRetakeClicked(_ sender: UIButton) {
        Helper.showActionAlert(onVC: self, onTakePhoto: {
            let cameraViewController = CameraViewController(croppingParameters: self.croppingParameters, allowsLibraryAccess: true) { [weak self] image, asset in
                self?.imageView.isHidden = false
                self?.btnSubmit.isHidden = false
                self?.btnRetake.isHidden = false
                self?.imageView.image = image
                self?.dismiss(animated: true, completion: nil)
            }
            
            self.present(cameraViewController, animated: true, completion: nil)
        }) {
            let libraryViewController = CameraViewController.imagePickerViewController(croppingParameters: self.croppingParameters) { [weak self] image, asset in
                self?.imageView.isHidden = false
                self?.btnSubmit.isHidden = false
                self?.btnRetake.isHidden = false
                self?.imageView.image = image
                self?.dismiss(animated: true, completion: nil)
            }
            
            self.present(libraryViewController, animated: true, completion: nil)
        }
        
        
    }
    
    
}

extension UploadIDViewController {
    func designUI() {
        self.imageView.isHidden = true
        self.btnRetake.layer.cornerRadius = 4.0
        self.btnSubmit.layer.cornerRadius = 4.0
        self.btnRetake.layer.borderWidth = 2.0
        self.btnRetake.layer.borderColor = self.color
        self.btnSubmit.layer.borderWidth = 2.0
        self.btnSubmit.layer.borderColor = self.color
        self.btnSubmit.isHidden = true
        self.btnRetake.isHidden = true
        self.lblBack.isUserInteractionEnabled = true
        self.imgBack.isUserInteractionEnabled = true
        self.lblBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
}
