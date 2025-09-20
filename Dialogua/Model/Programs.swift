//
//  Programs.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import SwiftData
import Foundation
@Model
class Program {
    @Attribute(.unique) var id: UUID = UUID()
    var programCode: String
    var title: String
    var chapter: String
    var desc: String
    init(id: UUID, programCode: String, title: String, chapter: String, desc: String) {
        self.id = id
        self.programCode = programCode
        self.title = title
        self.chapter = chapter
        self.desc = desc
    }
}
