//
//  PurchaseResult.swift
//  NGNTech
//

import Foundation

enum PurchaseResult: Equatable {
    case success
    case failure(reason: String)
}
