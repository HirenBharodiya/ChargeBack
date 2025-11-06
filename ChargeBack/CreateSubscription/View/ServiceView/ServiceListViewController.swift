//
//  ServiceListViewController.swift
//  ChargeBack
//
//  Created by Hiren Bharodiya on 06/11/25.
//

import UIKit

class ServiceListViewController: UIViewController {
    
    var subscriptions: [SubscriptionModel] = []
    var onSelect: ((SubscriptionModel) -> Void)?
    
    @IBOutlet weak var tableView: UITableView!
    
    @IBOutlet weak var viewSearchBar: UIView!

    override func viewDidLoad() {
        super.viewDidLoad()

        setUI()
    }
    
    func setUI() {
        viewSearchBar.applyCornerRadius(16.0)
        viewSearchBar.layer.borderWidth = 1.0
        viewSearchBar.layer.borderColor = UIColor.natural300.cgColor
        
        tableView.register(UINib(nibName: "ServiceTableViewCell", bundle: nil), forCellReuseIdentifier: "ServiceTableViewCell")
        tableView.delegate = self
        tableView.dataSource = self
    }

    func setup(subscriptions: [SubscriptionModel]) {
        self.subscriptions = subscriptions
    }
}

extension ServiceListViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return subscriptions.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ServiceTableViewCell", for: indexPath) as? ServiceTableViewCell else {
            fatalError("Could not dequeue ProductCell")
        }
        
        cell.lblTitle?.text = subscriptions[indexPath.row].serviceName
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        onSelect?(subscriptions[indexPath.row])
    }
}
