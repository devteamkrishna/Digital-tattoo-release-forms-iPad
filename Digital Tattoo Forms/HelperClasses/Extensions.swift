//
//  Extensions.swift
//  Digital Tattoo Forms
//
//  Created by Mac48 on 05/11/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import Foundation
import SDWebImage
import UIKit
extension Notification.Name
{
    static let planUpgraded = Notification.Name("PlanUpgraded")
    
}
extension UIImageView {
    func loadImage(string: String, placeHolder: UIImage = #imageLiteral(resourceName: "placeholder"), completion: ((UIImage?) -> ())? = nil) {
        sd_imageIndicator = SDWebImageActivityIndicator.gray
        if string.isEmpty {
            self.image = placeHolder
        } else {
            self.sd_setImage(with: URL(string: string), placeholderImage: placeHolder, completed: { (image, error, cacheType, imageURL) in
                self.layoutIfNeeded()
                completion?(image)
            })
        }
        
    }
}

extension String{
    func checkPhoneNumberError() -> String?{
        let s = self.trimmingCharacters(in: .whitespacesAndNewlines)
        if s.isEmpty || !(s.count >= 7 && s.count <= 13 ){
            return "Please enter a valid phone number within the range of 7-13 digits"
        }
        return nil
    }
}
