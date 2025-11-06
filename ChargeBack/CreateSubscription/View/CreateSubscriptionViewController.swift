//
//  CreateSubscriptionViewController.swift
//  ChargeBack
//
//  Created by Hiren Bharodiya on 06/11/25.
//

import UIKit

class CreateSubscriptionViewController: UIViewController {
    
    @IBOutlet weak var lblService: UILabel!
    @IBOutlet weak var lblServiceName: UILabel!
    @IBOutlet weak var lblServiceAmount: UILabel!
    @IBOutlet weak var btnAddService: UIButton!
    
    @IBOutlet weak var viewService: UIView!
    @IBOutlet weak var viewFirstContainer: UIView!
    @IBOutlet weak var viewSecondContainer: UIView!
    
    @IBOutlet weak var txfStartDate: UITextField!
    @IBOutlet weak var viewFrequaency: UIView!
    @IBOutlet weak var viewActive: UIView!
    
    @IBOutlet weak var lblCategory: UILabel!
    
    @IBOutlet weak var Statusswitch: UISwitch!
    
    private var viewModel = CreateSubscriptionViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setUI()
    }
    
    func setUI() {
        viewService.applyCornerRadius(16)
        viewFirstContainer.applyCornerRadius(16)
        viewSecondContainer.applyCornerRadius(16)
        
        txfStartDate.applyCornerRadius(8.0)
    }
    
    func setServiceData(_ service: SubscriptionModel) {
        lblService.text = service.serviceName
        lblServiceName.text = service.serviceName
        lblServiceAmount.text = String(service.amount)
        lblCategory.text = service.category
        
        lblService.textColor = .baseBlack
        lblServiceName.textColor = .baseBlack
        
        Statusswitch.isOn = service.isActive
    }
    
    // MARK: Button Click Event Methods
    
    @IBAction func onClickAddService(_ sender: Any) {
        let serviewListVC = ServiceListViewController(nibName: "ServiceListViewController", bundle: nil)
        serviewListVC.setup(subscriptions: viewModel.subscriptions)
        serviewListVC.onSelect = { [weak self] service in
            self?.setServiceData(service)
            serviewListVC.dismiss(animated: true)
        }
        self.navigationController?.present(serviewListVC, animated: true)
    }
}
