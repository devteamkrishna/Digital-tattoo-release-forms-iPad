//
//  SignatureViewController.swift
//  Digital Tattoo Forms
//
//  Created by Lalit on 10/09/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import SwiftSignatureView

class SignatureViewController: UIViewController {

    @IBOutlet weak var btnClear: UIButton!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var signatureView: SwiftSignatureView!
    @IBOutlet weak var btnDonr: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        signatureView.delegate = self
    }
    
    @IBAction func btnDoneClick(_ sender: UIButton) {
        let croppedImage = self.signatureView.getCroppedSignature() ?? UIImage()
        passData?.signImage(image: croppedImage)
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func btnClearClick(_ sender: UIButton) {
        signatureView.clear()
    }
    
    
    @IBAction func btnBackClick(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
    
}

extension SignatureViewController: SwiftSignatureViewDelegate {
    func swiftSignatureViewDidDrawGesture(_ view: ISignatureView, _ tap: UIGestureRecognizer) {
        
    }
    
    func swiftSignatureViewDidDraw(_ view: ISignatureView) {
        
    }
    
    func swiftSignatureViewDidTapInside(_ view: ISignatureView) {
        print("okha")
    }
    
    func swiftSignatureViewDidPanInside(_ view: ISignatureView, _ pan: UIPanGestureRecognizer) {
        print("okha")
    }
    
    
    
//    func swiftSignatureViewDidTapInside(_ view: ISignatureView) {
//        print("swiftSignatureViewDidDrawGesture")
//    }
//
//    func swiftSignatureViewDidPanInside(_ view: ISignatureView, _ pan: UIPanGestureRecognizer) {
//        print("swiftSignatureViewDidDraw")
//    }
//
//
//
//    func swiftSignatureViewDidDrawGesture(_ view: ISignatureView, _ tap: UIGestureRecognizer) {
//        print("swiftSignatureViewDidDrawGesture")
//    }
//
//    func swiftSignatureViewDidDraw(_ view: ISignatureView) {
//        print("swiftSignatureViewDidDraw")
//    }

}
