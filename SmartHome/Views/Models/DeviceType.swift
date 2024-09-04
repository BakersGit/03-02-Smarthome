import Foundation

enum DeviceType: String, CaseIterable, Identifiable {
    case light = "Licht"
    case thermostat = "Heizung"
    case lock = "Schloss"
    var id: String {rawValue}
}
