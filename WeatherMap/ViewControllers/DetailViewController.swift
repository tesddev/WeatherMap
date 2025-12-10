//
//  DetailViewController.swift
//  WeatherMap
//
//  Created by Tes on 10/12/2025.
//

import UIKit

final class DetailViewController: UIViewController {
    
    @IBOutlet weak var descriptionLabel: UILabel!
    
    var viewModel: DetailViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        descriptionLabel.text = "The weather condition of \(viewModel.city) is:\n\n\(viewModel.description) with temperature of \(viewModel.temperatureText)"
    }
}

