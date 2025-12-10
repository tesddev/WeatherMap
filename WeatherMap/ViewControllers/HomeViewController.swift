//
//  HomeViewController.swift
//  WeatherMap
//
//  Created by Tes on 10/12/2025.
//

import UIKit

final class HomeViewController: UIViewController {
    
    @IBOutlet weak var cityTextField: UITextField!
    @IBOutlet weak var weatherSummaryLabel: UILabel!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    
    // Dependency injection (can be injected from SceneDelegate or AppDelegate)
    private lazy var viewModel: HomeViewModel = {
        let weatherService = OpenWeatherService(apiKey: APIKeys.openWeatherMapAPIKey)
        let favoriteStore = UserDefaultsFavoriteCityStore()
        return HomeViewModel(weatherService: weatherService,
                             favoriteStore: favoriteStore)
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        activityIndicator.hidesWhenStopped = true
        activityIndicator.stopAnimating()
        setupBindings()
        viewModel.loadFavoriteCity()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: false)
        self.activityIndicator.isHidden = true
    }
    
    private func setupBindings() {
        viewModel.onFavoriteLoaded = { [weak self] city in
            self?.cityTextField.text = city
        }
        
        viewModel.onWeatherLoaded = { [weak self] data in
            self?.weatherSummaryLabel.text = "\(data.description), \(data.temperatureText)"
        }
        
        viewModel.onError = { [weak self] message in
            let alert = UIAlertController(title: "Error",
                                          message: message,
                                          preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self?.present(alert, animated: true)
        }
        
        viewModel.onLoadingChanged = { [weak self] isLoading in
            if isLoading {
                self?.activityIndicator.startAnimating()
            } else {
                self?.activityIndicator.stopAnimating()
            }
        }
    }
    
    @IBAction func getWeatherTapped(_ sender: UIButton) {
        let city = cityTextField.text ?? ""
        viewModel.searchWeather(for: city)
    }
    
    @IBAction func saveFavoriteTapped(_ sender: UIButton) {
        let city = cityTextField.text ?? ""
        viewModel.saveFavorite(city: city)
    }
    
    @IBAction func showDetailsTapped(_ sender: UIButton) {
        guard let _ = viewModel.lastWeather else {
            // nothing loaded yet
            let alert = UIAlertController(title: "No Data",
                                          message: "Please fetch weather first.",
                                          preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }
        performSegue(withIdentifier: "showDetail", sender: nil)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDetail",
           let detailVC = segue.destination as? DetailViewController,
           let data = viewModel.lastWeather {
            detailVC.viewModel = DetailViewModel(weatherViewData: data)
        }
    }
}
