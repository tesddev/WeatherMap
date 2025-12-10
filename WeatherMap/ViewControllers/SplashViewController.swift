//
//  SplashViewController.swift
//  WeatherMap
//
//  Created by Tes on 10/12/2025.
//

import UIKit

final class SplashViewController: UIViewController {
    
    private let viewModel = SplashViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewModel.onFinish = { [weak self] in
            self?.performSegue(withIdentifier: "showHome", sender: nil)
        }
        
        viewModel.start()
    }
    
    // view lifecycle demonstration
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // e.g. hide nav bar
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
}
