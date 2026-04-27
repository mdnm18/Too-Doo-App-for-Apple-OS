import Foundation
import SwiftData

@Model
final class NoteItem {
    var id: UUID
    var title: String
    var content: String
    var createdAt: Date
    var colorHex: String
    @Attribute(.externalStorage) var imageData: Data?
    @Attribute(.externalStorage) var audioData: Data?
    
    init(title: String, content: String, colorHex: String = "#3B82F6", imageData: Data? = nil, audioData: Data? = nil) {
        self.id = UUID()
        self.title = title
        self.content = content
        self.createdAt = Date()
        self.colorHex = colorHex
        self.imageData = imageData
        self.audioData = audioData
    }
}
