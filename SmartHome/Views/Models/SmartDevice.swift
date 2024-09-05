import Foundation

struct SmartDevice: Identifiable {
    var id = UUID()
    var name: String
    var type: DeviceType
    var isOn: Bool = false
    var temperature: Double = 20.00
    var isLocked: Bool = true
    
    var icon: String {
        
    switch type {
    case .light:
        return "sun.max"
    case .thermostat:
        return "thermometer.snowflake"
    case .lock:
        return "key.radiowaves.forward"
        }
    }
}

