//
//  Media.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//
import Foundation
import SwiftData

@Model
class Media {
    @Attribute(.unique) var id: UUID = UUID()
    var mediaType: String
    
}
