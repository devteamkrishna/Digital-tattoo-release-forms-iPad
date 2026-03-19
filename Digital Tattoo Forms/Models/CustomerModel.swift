//
//  CustomerModel.swift
//  Digital Tattoo Forms
//
//  Created by Mac48 on 05/11/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import Foundation
import SwiftyJSON

class CustomerModel
{
    
    var dob = ""
    var address = ""
    var gender = ""
    var gimage = ""
    var hours = ""
    var id = ""
    var idProofImage = ""
    var illness = [String]()
    var location = ""
    var name = ""
    var phone = ""
    var price = ""
    var signatureImage = ""
    var tattooArtistId = ""
    var tattooDescription = ""
    var tattooArtistName = ""
    var type = ""
    var service = ""
    var serviceDetails = ""
    var email = ""
    var hearAboutUs = ""
    
    //    for sending data only
    var idImage: UIImage?  = nil
    var sigImage: UIImage? = nil
    var gImage: UIImage? = nil
    
    class func from(json: JSON) -> CustomerModel
    {
        let ret = CustomerModel()
        ret.dob = json["DOB"].stringValue
        ret.address = json["address"].stringValue
        ret.gender = json["gender"].stringValue
        ret.gimage = json["gimage"].stringValue
        ret.hours = json["hours"].stringValue
        ret.id = json["customers_id"].stringValue
        ret.idProofImage = json["idProofImage"].stringValue
        
        if let keys = json["illness"].dictionary?.keys{
            for key in keys{
                var string = json["illness"][key].stringValue
                string = string.replacingOccurrences(of: "(", with: "")
                string = string.replacingOccurrences(of: "\n    ", with: "")
                string = string.replacingOccurrences(of: "\n)", with: "")
                string = string.replacingOccurrences(of: "\n    ", with: "")
                string = string.replacingOccurrences(of: "\"", with: "")
                ret.illness.append(string)
            }
        }
//        ret.illness = json["illness"].array as? [String] ?? []
        ret.location = json["location"].stringValue
        ret.name = json["name"].stringValue
        ret.phone = json["phone"].stringValue
        ret.price = json["price"].stringValue
        ret.signatureImage = json["signatureImage"].stringValue
        ret.tattooArtistName = json["artistName"].stringValue
        ret.tattooArtistId = json["tattooArtistId"].stringValue
        ret.tattooDescription = json["tattooDescription"].stringValue
        ret.type = json["type"].stringValue
        ret.service = json["service"].stringValue
        ret.email = json["email"].stringValue
        ret.serviceDetails = json["serviceDetails"].stringValue
        return ret
    }
    
    func dictForAPI() -> [String: AnyObject]{
        var params:[String: AnyObject] = ["tattooArtistId": tattooArtistId as AnyObject,
                                          "name": name as AnyObject,
                                          "email": email as AnyObject,
                                          "location": location as AnyObject,
                                          "tattooDescription": tattooDescription as AnyObject,
                                          "type": type as AnyObject,
                                          "price": price as AnyObject,
                                          "address": address as AnyObject,
                                          "DOB": dob as AnyObject,
                                          "phone": phone as AnyObject,
                                          "gender": gender as AnyObject,
                                          "illness": illness as AnyObject,
                                          "hours": hours as AnyObject]
        
        if SharedData.shared.currentCustomerOperation == .edit{
            params.updateValue(id as AnyObject, forKey: "cutomerId")
        }
        
        return params
    }
    
    func getUserData() -> CustomerModel?
    {
        var ret: CustomerModel?
        
        if let json = UserDefaultsData.getJSON(.user)
        {
            ret = CustomerModel.from(json: json)
        }
        
        return ret
    }
    
    func arrayForPDF() -> [[String: Any]]{
        var array = [[String: Any]]()
        array.append(["Artist Name": tattooArtistName])
        array.append(["Location": location])
        array.append(["Type": type])
        array.append(["Tattoo Description": tattooDescription])
        array.append(["Price": price])
        array.append(["Estimated Hours": hours])
        array.append(["Name": name])
        array.append(["Address": address])
        array.append(["D.O.B.": dob])
        array.append(["Phone": phone])
        array.append(["Gender": gender])
        array.append(["Email": email])
        array.append(["Illness": illness.joined(separator: ", ")])
        
        if let url = URL.init(string: idProofImage) {
            do {
                let data = try Data.init(contentsOf: url)
                idImage = UIImage.init(data: data)
            }
            catch let error {
                print(error.localizedDescription)
            }
        }
        
        if let url = URL.init(string: gimage) {
            do {
                let data = try Data.init(contentsOf: url)
                gImage = UIImage.init(data: data)
            }
            catch let error {
                print(error.localizedDescription)
            }
        }
        
        if let url = URL.init(string: signatureImage) {
            do {
                let data = try Data.init(contentsOf: url)
                sigImage = UIImage.init(data: data)
            }
            catch let error {
                print(error.localizedDescription)
            }
        }
        
        if idImage != nil{
            array.append(["ID Proof": idImage!])
        }
        if gImage != nil{
            array.append(["Guardian Proof": gImage!])
        }
        if sigImage != nil{
            array.append(["Signature": sigImage!])
        }
        return array
    }
}
