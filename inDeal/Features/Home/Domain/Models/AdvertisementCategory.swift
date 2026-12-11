//
//  AdvertisementCategory.swift
//  inDeal
//
//  Created by Andrew on 11.12.2026.
//

import Foundation

enum AdvertisementCategory: String, CaseIterable, Identifiable {
    case smartphones
    case computers
    case accessories
    
    var id: String {
        rawValue
    }
    
    var title: String {
        switch self {
        case .smartphones:
            return "Смартфоны"
        case .computers:
            return "Компьютеры"
        case .accessories:
            return "Аксессуары"
        }
    }
}
