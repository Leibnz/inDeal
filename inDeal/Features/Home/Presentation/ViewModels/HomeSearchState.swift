//
//  HomeSearchState.swift
//  inDeal
//
//  Created by Andrew on 08.12.2026.
//

import Foundation

enum HomeSearchState: Equatable {
    case idle
    case results([Advertisement])
    case empty
}
