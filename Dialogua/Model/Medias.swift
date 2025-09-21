//
//  Media.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//
import Foundation
import SwiftData

@Model
class Medias {
    @Attribute(.unique) var id: UUID = UUID()
    var mediaType: String
    var url: String
    
    init(id: UUID, mediaType: String, url: String) {
        self.id = id
        self.mediaType = mediaType
        self.url = url
    }
}
