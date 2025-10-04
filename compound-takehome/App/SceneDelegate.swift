//
//  AdvisorSnapshot.swift
//  compound-takehome
//
//  Created by Patrick Meyer on 10/3/25.
//


import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        
        guard let ws = scene as? UIWindowScene else { return }
        
        let window = UIWindow(windowScene: ws)
        let repo = FirmRepository(api: MockAPI(bundle: .main))
        window.rootViewController = UINavigationController(rootViewController: AdvisorListViewController(repository: repo))
        window.makeKeyAndVisible()
        self.window = window
        
    }
}
