//
//  WebViewController.swift
//  Digital Tattoo Forms
//
//  Created by Sahil Manchanda on 09/11/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import Foundation
import UIKit
import WebKit
import SwiftyDropbox
protocol WebViewDelegate {
    func onClose()
}
class WebViewController: UIViewController{
    
    var model: CustomerModel?
    var delegate: WebViewDelegate?
    var isDismiss = true
    
    public let webView: WKWebView = {
        let v = WKWebView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupWebView()
        DispatchQueue.main.async {
            self.setupData()
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        if !isDismiss {
            self.navigationItem.title = "Customer Report"
            self.navigationController?.navigationBar.isHidden = false
            self.navigationController?.view.makeToastActivity(.center)
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        if !isDismiss {
            self.navigationController?.navigationBar.isHidden = true
        }
    }
    
    func setupData(){
        guard let model = model else {return}
        let s = getHTML(data: model)
        webView.navigationDelegate = self
        webView.loadHTMLString(s, baseURL: nil)
    }
    
    func setupWebView() {
        webView.backgroundColor = .white
        view.addSubview(webView)
        let constraints = [
            webView.topAnchor.constraint(equalTo: view.topAnchor),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ]
        NSLayoutConstraint.activate(constraints)
    }
    
}
extension WebViewController: WKUIDelegate{
    
}
extension WebViewController: WKNavigationDelegate{
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        guard let model = model else {return}
        
        let path = createPDF(html: getHTML(data: model), formmatter: webView.viewPrintFormatter(), filename: "report")
        print("Path: \(path)")

        if let fileData = FileManager.default.contents(atPath: path) {
            //DropboxManager.shared.uploadPDFForAdmin(title: "\(Helper.PDFName()) \(model.name)", artistName: "\(model.tattooArtistName)", data: fileData)
            DropboxManager.shared.uploadPDF(title: "\(Helper.PDFName()) \(model.name)", artistName: "\(model.tattooArtistName)", data: fileData)
        }
        
        if isDismiss {
            delegate?.onClose()
            dismiss(animated: false)
        }
        else {
            self.navigationController?.view.hideToastActivity()
        }
    }
}
