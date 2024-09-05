
import SwiftUI

struct SmartDeviceView: View {
    @Binding var device: SmartDevice

    var body: some View {
        HStack{
            HStack {
                // Icnon
                Image(systemName: device.icon)
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.mint)
                // Name
                VStack(alignment: .leading) {
                    Text(device.name)
                        .font(.headline)
                    // Types
                    Text(device.type.rawValue)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
            }
            Spacer()
// Type - Licht
            VStack(alignment: .center) {
                if device.type == .light {
                    Toggle("", isOn: $device.isOn)
                        .labelsHidden()
                        .tint(.mint)
                }
                
// Type - Schloss
                
                if device.type == .lock {
                    Button(action: {
                        device.isLocked.toggle()
                    }) {
                        Image(systemName: device.isLocked ? "door.french.closed" : "door.french.open")
                            .foregroundColor(device.isLocked ? .red : .green)
                    }
                }
                
// Type - Heizung
                
                if device.type == .thermostat {
                    Slider(value: $device.temperature, in: 15...30, step: 0.5)
                        .frame(width: 110)
                        .tint(.mint)
                    Text(String(format: "%.1f°C", device.temperature))

                }
            }
            
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 20)
    }
}

#Preview {
    VStack {
        SmartDeviceView(device: .constant(
            SmartDevice(name: "Wohnzimmer", type: .light)
        ))
        SmartDeviceView(device: .constant(
            SmartDevice(name: "Haustür", type: .lock, isLocked: true)
        ))
        SmartDeviceView(device: .constant(
            SmartDevice(name: "Heizung", type: .thermostat, temperature: 27.5)
        ))
    }
}
