//
//  Item.swift
//  ArtPDF
//
//  Created by Davron Usmanov on 15/01/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
