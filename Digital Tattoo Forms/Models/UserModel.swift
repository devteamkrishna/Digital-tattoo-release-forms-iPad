//
//  UserModel.swift
//  Digital Tattoo Forms
//
//  Created by Mac48 on 05/11/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import Foundation
import SwiftyJSON

class UserModel
{
    var email = ""
    var fullName = ""
    var id = 0
    var adminId = 0
    var shopName = ""
    var shopOwnerName = ""
    var shopAddress = ""
    var phoneNumber = ""
    
    class func from(json: JSON) -> UserModel
    {
        let ret = UserModel()
        
        ret.email = json["email"].stringValue
        ret.fullName = json["fullName"].stringValue
        ret.id = json["id"].intValue
        ret.adminId = json["adminId"].intValue
        ret.shopName = json["shopName"].stringValue
        ret.shopOwnerName = json["shopOwnerName"].stringValue
        ret.shopAddress = json["shopAddress"].stringValue
        ret.phoneNumber = json["phoneNumber"].stringValue
        return ret
    }
    
    func getUserData() -> UserModel?
    {
        var ret: UserModel?
        
        if let json = UserDefaultsData.getJSON(.user)
        {
            ret = UserModel.from(json: json)
        }
        
        return ret
    }
    
    func saveUserData(_ json:JSON)
    {
        UserDefaultsData.saveJSON(json: json, key: .user)
    }
    
    func updateUserData(key: String, value: String)
    {
        if let json = UserDefaultsData.getJSON(.user)
        {
            var jsonData = json
            jsonData[key].string = value
            saveUserData(jsonData)
        }
    }
}
