//
//  SplashViewController.swift
//  GhadeerFit
//
//  Created on 12/4/2025.
//

import UIKit

class SplashViewController: UIViewController {
    
    @IBOutlet weak var appIconImageView: UIImageView!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        startAnimation()
    }
    
    private func setupUI() {
        // Set app icon - try to load from image asset first, then fallback methods
        if let splashIcon = UIImage(named: "SplashIcon") {
            appIconImageView.image = splashIcon
        } else if let appIcon = UIImage(named: "AppIcon") {
            appIconImageView.image = appIcon
        } else {
            // Try to load from file path as fallback
            if let bundlePath = Bundle.main.resourcePath {
                let fullPath = (bundlePath as NSString).appendingPathComponent("Assets.xcassets/AppIcon.appiconset/AppIcon.png")
                if FileManager.default.fileExists(atPath: fullPath) {
                    appIconImageView.image = UIImage(contentsOfFile: fullPath)
                }
            }
        }
        
        // Configure image view
        appIconImageView.contentMode = .scaleAspectFit
        appIconImageView.layer.cornerRadius = 40
        appIconImageView.clipsToBounds = true
        
        // Configure activity indicator
        activityIndicator.style = .large
        activityIndicator.color = .systemOrange
        activityIndicator.startAnimating()
    }
    
    private func startAnimation() {
        // Add fade-in animation for icon
        appIconImageView.alpha = 0
        UIView.animate(withDuration: 0.5, delay: 0.2, options: .curveEaseIn, animations: {
            self.appIconImageView.alpha = 1
        })
        
        // Wait for minimum splash duration, then transition to main screen
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            self.transitionToMainScreen()
        }
    }
    
    private func transitionToMainScreen() {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first else {
            return
        }
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let mainViewController = storyboard.instantiateViewController(withIdentifier: "MainViewController") as? ViewController {
            window.rootViewController = mainViewController
            UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: nil, completion: nil)
        }
    }
}

