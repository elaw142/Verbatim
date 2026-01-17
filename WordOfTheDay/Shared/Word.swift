import Foundation

// Shared data model for Word of the Day
struct Word: Codable, Identifiable {
    var id: String { word }
    let word: String
    let partOfSpeech: String
    let definition: String
    let example: String?
    let pronunciation: String?
    
    enum CodingKeys: String, CodingKey {
        case word
        case partOfSpeech = "partOfSpeech"
        case definition
        case example
        case pronunciation
    }
}

// For Merriam-Webster API response
struct MerriamWebsterEntry: Codable {
    let hwi: HeadwordInfo?
    let fl: String? // part of speech
    let def: [Definition]?
    
    struct HeadwordInfo: Codable {
        let hw: String?
        let prs: [Pronunciation]?
    }
    
    struct Definition: Codable {
        let sseq: [[DefinitionBlock]]?
    }
    
    struct DefinitionBlock: Codable {
        let sd: String? // sense definition
        let dt: [[DefinitionText]]?
    }
    
    struct DefinitionText: Codable {
        let t: String? // text
    }
    
    struct Pronunciation: Codable {
        let mw: String? // phonetic spelling
    }
}
