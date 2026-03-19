//
//  SharedData.swift
//  Digital Tattoo Forms
//
//  Created by Sahil Manchanda on 06/11/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import Foundation

public class SharedData: NSObject{
    static let shared = SharedData()
    // Necessary for making it singleton
    private override init(){
        super.init()
    }
    var adminPassword = ""
    var artistPassword = ""
    var currentCustomerOperation: CustomerOperation = .create{
        didSet{
            if currentCustomerOperation == .create{
                currentCustomer = CustomerModel()
            }
        }
    }
    var currentCustomer = CustomerModel()
    enum CustomerOperation {
        case create,edit
    }
}
