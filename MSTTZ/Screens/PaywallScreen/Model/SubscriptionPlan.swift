import Foundation

enum SubscriptionPlan {
    case monthly
    case yearly
    
    var title: String {
        switch self {
        case .monthly:
            return "199/месяц"
        case .yearly:
            return "999/год"
        }
    }
    
    var price: String {
        switch self {
        case .monthly:
            return "199"
        case .yearly:
            return "999"
        }
    }
}
