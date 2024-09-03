import Foundation

struct SmartDevice: Identifiable, Hashable {
    var id = UUID()
    var name: String
    var type: DeviceType
    var isOn: Bool = false
    var temperature: Double = 20.00
    var isLocked: Bool = true
}
