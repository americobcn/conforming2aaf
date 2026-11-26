import Foundation

/// One JSON line printed by the Python engine (`conform2aaf` CLI).
nonisolated enum EngineEvent: Sendable {
    case progress(stage: String, message: String)
    case warning(String)
    case report(EngineReport)
    case result(EngineResult)
    case error(String)

    /// Like `decode`, but a line that breaks the protocol becomes an `.error` instead of being lost.
    static func parse(line: Data) -> EngineEvent {
        do {
            return try decode(line: line)
        } catch {
            let start = String(decoding: line, as: UTF8.self).prefix(120)
            return .error("Respuesta del motor ilegible (\(reason(for: error))): \(start)")
        }
    }

    /// Names the offending field, e.g. «falta el campo clips.0.note».
    private static func reason(for error: Error) -> String {
        func field(_ path: [any CodingKey]) -> String {
            path.map { $0.intValue.map(String.init) ?? $0.stringValue }.joined(separator: ".")
        }
        return switch error {
        case DecodingError.keyNotFound(let key, let context):
            "falta el campo \(field(context.codingPath + [key]))"
        case DecodingError.typeMismatch(_, let context):
            "tipo inesperado en el campo \(field(context.codingPath))"
        case DecodingError.valueNotFound(_, let context):
            "campo vacío: \(field(context.codingPath))"
        default:
            "no es un evento JSON válido"
        }
    }

    static func decode(line: Data) throws -> EngineEvent {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        struct Head: Decodable { let type: String; let stage: String?; let message: String? }
        let head = try decoder.decode(Head.self, from: line)
        switch head.type {
        case "progress": return .progress(stage: head.stage ?? "", message: head.message ?? "")
        case "warning": return .warning(head.message ?? "")
        case "report": return .report(try decoder.decode(EngineReport.self, from: line))
        case "result": return .result(try decoder.decode(EngineResult.self, from: line))
        default: return .error(head.message ?? "Evento desconocido: \(head.type)")
        }
    }
}

nonisolated struct EngineReport: Decodable, Sendable {
    struct TimelineInfo: Decodable, Sendable {
        let name: String
        let rate: String
        let startTc: String?
        let picture: Bool?
        let tracks: [TrackInfo]
    }
    struct TrackInfo: Decodable, Sendable {
        let name: String
        let clips: Int
    }
    let timeline: TimelineInfo
    let counts: [String: Int]
    let clips: [ClipRow]

    func count(of status: ClipStatus) -> Int { counts[status.rawValue] ?? 0 }
}

nonisolated struct ClipRow: Decodable, Identifiable, Hashable, Sendable {
    let id: String
    let track: String
    let name: String
    let recordIn: String?
    let recordOut: String?
    let sourceIn: String?
    let channel: Int?
    let scene: String?
    let take: String?
    let tape: String?
    let status: ClipStatus
    let note: String
    let file: String?
    let candidates: [String]
}

nonisolated struct EngineResult: Decodable, Sendable {
    let output: String
    let clipsWritten: Int
    let clipsSkipped: Int
    let mediaDir: String?
    let mediaFiles: Int
    let mediaBytes: Int
}
