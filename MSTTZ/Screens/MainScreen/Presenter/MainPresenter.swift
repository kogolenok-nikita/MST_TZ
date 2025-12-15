import UIKit

protocol MainPresenterProtocol: AnyObject {
    func attachView(_ view: MainViewProtocol)
    func viewDidLoad()
}

final class MainPresenter: MainPresenterProtocol {
    private weak var view: MainViewProtocol?
    private let router: RouterProtocol
    
    init(router: RouterProtocol) {
        self.router = router
    }
    
    func attachView(_ view: MainViewProtocol) {
        self.view = view
    }
    
    func viewDidLoad() {
    }
}
