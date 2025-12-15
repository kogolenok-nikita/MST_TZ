import Foundation

struct OnboardSlide {
    let iconName: String
    let title: String
}

extension OnboardSlide {
    static let slides: [OnboardSlide] = [
        OnboardSlide(iconName: "house", title: "Title Onboarding 1"),
        OnboardSlide(iconName: "clock", title: "Title Onboarding 2"),
    ]
}
