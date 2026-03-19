//
//  DropboxManager.swift
//  Digital Tattoo Forms
//
//  Created by Sahil Manchanda on 10/11/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import Foundation
import SwiftyDropbox

class DropboxManager: NSObject{
    static let shared = DropboxManager()
    let onlinePath = "/customers.txt"
    let path = "/Apps/Digital Tattoo Forms/"
    let adminClient = DropboxClient(accessToken: Constants.dropboxAccessToken)
    
    override private init() {
        // making it singleton
    }
    
    func sync(email: String){
        guard let authorizedClient = DropboxClientsManager.authorizedClient else {
            print("Client not authorized to upload email")
            return
        }
        // Download to URL
        authorizedClient.files.download(path: onlinePath)
        .response { response, error in
            if let response = response {
                var fileContents = String(data: response.1, encoding: .utf8) ?? ""
                fileContents += "\n\(email)"
                self.uploadEmails(text: fileContents)
            } else if let error = error {
                print(error)
            }
        }
        .progress { progressData in
            print(progressData)
        }
    }
    
    func syncArtistBased(phone: String, artistName: String) {
        guard let authorizedClient = DropboxClientsManager.authorizedClient else {
            print("Client not authorized to upload email")
            return
        }
        // Download to URL
        if let data = phone.data(using: .utf8) {
            authorizedClient.files.upload(path: "\(path)\(artistName)/Phone/phone.txt", input: data)
            .response { response, error in
                if let response = response {
                    print(response)
                } else if let error = error {
                    print(error)
                    
                    authorizedClient.files.download(path: "\(self.path)\(artistName)/Phone/phone.txt")
                    .response { response, error in
                        if let response = response {
                            var fileContents = String(data: response.1, encoding: .utf8) ?? ""
                            fileContents += "\n\(phone)"
                            self.uploadPhones(text: fileContents, artistName: artistName)
                        } else if let error = error {
                            print(error)
                        }
                    }
                }
            }
            .progress { progressData in
                print(progressData)
            }
        }
    }
    
    func syncArtistBased(email: String, artistName: String) {
        guard let authorizedClient = DropboxClientsManager.authorizedClient else {
            print("Client not authorized to upload email")
            return
        }
        // Download to URL
        if let data = email.data(using: .utf8) {
            authorizedClient.files.upload(path: "\(path)\(artistName)/Email/email.txt", input: data)
            .response { response, error in
                if let response = response {
                    print(response)
                } else if let error = error {
                    print(error)
                    
                    authorizedClient.files.download(path: "\(self.path)\(artistName)/Email/email.txt")
                    .response { response, error in
                        if let response = response {
                            var fileContents = String(data: response.1, encoding: .utf8) ?? ""
                            fileContents += "\n\(email)"
                            self.uploadEmails(text: fileContents, artistName: artistName)
                        } else if let error = error {
                            print(error)
                        }
                    }
                }
            }
            .progress { progressData in
                print(progressData)
            }
        }
    }
    
    func uploadEmails(text: String) {
        guard let authorizedClient = DropboxClientsManager.authorizedClient else {
            print("Client not authorized to upload email")
            return
        }
        
        if let data = text.data(using: .utf8){
            authorizedClient.files.upload(path: onlinePath, mode: .overwrite, autorename: false, clientModified: Date(), mute: false, propertyGroups: nil, strictConflict: false, input: data).progress { (progress) in
                print(progress.fractionCompleted)
            }.response { (meta, error) in
                if let meta = meta{
                    print(meta.description)
                }else if let error = error{
                    print(error)
                }
            }
        }
    }
    
    func uploadPhones(text: String, artistName: String) {
        guard let authorizedClient = DropboxClientsManager.authorizedClient else {
            print("Client not authorized to upload email")
            return
        }
        
        if let data = text.data(using: .utf8) {
            authorizedClient.files.upload(path: "\(path)\(artistName)/Phone/phone.txt", mode: .overwrite, autorename: false, clientModified: Date(), mute: false, propertyGroups: nil, strictConflict: false, input: data).progress { (progress) in
                print(progress.fractionCompleted)
            }.response { (meta, error) in
                if let meta = meta{
                    print(meta.description)
                }else if let error = error{
                    print(error)
                }
            }
        }
    }
    
    func uploadEmails(text: String, artistName: String) {
        guard let authorizedClient = DropboxClientsManager.authorizedClient else {
            print("Client not authorized to upload email")
            return
        }
        
        if let data = text.data(using: .utf8) {
            authorizedClient.files.upload(path: "\(path)\(artistName)/Email/email.txt", mode: .overwrite, autorename: false, clientModified: Date(), mute: false, propertyGroups: nil, strictConflict: false, input: data).progress { (progress) in
                print(progress.fractionCompleted)
            }.response { (meta, error) in
                if let meta = meta{
                    print(meta.description)
                }else if let error = error{
                    print(error)
                }
            }
        }
    }
    
    func uploadPDFForAdmin(title: String, artistName: String, data: Data) {
        adminClient.files.upload(path: "\(path)\(artistName)/\(title).pdf", input: data)
        .response { response, error in
            if let response = response {
                print(response)
            } else if let error = error {
                print(error)
            }
        }
        .progress { progressData in
            print(progressData)
        }
    }
    
    func uploadPDF(title: String, artistName: String, data: Data){
        guard let authorizedClient = DropboxClientsManager.authorizedClient else{
            print("Client not authorized to upload pdf")
            return
        }
        authorizedClient.files.upload(path: "\(path)\(artistName)/\(title).pdf", input: data)
        .response { response, error in
            if let response = response {
                print(response)
            } else if let error = error {
                print(error)
            }
        }
        .progress { progressData in
            print(progressData)
        }
    }
}
