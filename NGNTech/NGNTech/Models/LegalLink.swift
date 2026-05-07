//
//  LegalLink.swift
//  NGNTech
//

import Foundation

enum LegalLink: Identifiable, Equatable {
    case terms
    case privacy

    var id: String { title }

    var title: String {
        switch self {
        case .terms:   return "Terms of Use"
        case .privacy: return "Privacy Policy"
        }
    }

    var url: URL {
        switch self {
        case .terms:   return URL(string: "https://example.com/terms")!
        case .privacy: return URL(string: "https://example.com/privacy")!
        }
    }
}
