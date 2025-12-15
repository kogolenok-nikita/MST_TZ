import UIKit

protocol BuilderProtocol {
    func createOnboardingScreen(router: RouterProtocol) -> UIViewController
    func createPaywallScreen(router: RouterProtocol) -> UIViewController
    func createMainScreen(router: RouterProtocol) -> UIViewController
}

final class Builder: BuilderProtocol {
    func createOnboardingScreen(router: RouterProtocol) -> UIViewController {
        let presenter = OnboardingPresenter(router: router)
        let view = OnboardingViewController(presenter: presenter)
        return view
    }
    
    func createPaywallScreen(router: RouterProtocol) -> UIViewController {
        let presenter = PaywallPresenter(router: router)
        let view = PaywallViewController(presenter: presenter)
        return view
    }
    
    func createMainScreen(router: RouterProtocol) -> UIViewController {
        let presenter = MainPresenter(router: router)
        let view = MainViewController(presenter: presenter)
        return view
    }
}
