import SwiftUI

struct RoomView: View {
    var devices: [SmartDevice]
    @Binding var active: Bool
    
    var body: some View {
        VStack {
// Button
            HStack {
                Button(action: { active = false })
                {Image(systemName: "x.circle.fill")
                        .resizable()
                        .frame(width: 27, height: 25)
                        .foregroundColor(.black)
                        .padding()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
            }
// Oben Licht
            HStack {
                ForEach(devices) { device in
                    if device.type == .light {
                        VStack {
                            Image(systemName: "lamp.floor.fill")
                                .imageScale(.large)
                                .foregroundStyle(device.isOn ? .orange : .black)
                            Text(device.name)
                                .font(.subheadline)
                        }
                        .padding()
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
// Mitte Heizung
            HStack {
                ForEach(devices) { device in
                    if device.type == .thermostat {
                        VStack {
                            Gauge(value: device.temperature, in: 10...30) {
                            Image(systemName: "thermometer.sun")
                            } currentValueLabel: {
                                Text("\(device.temperature, specifier: "%.1f")°C")
                            }
                            .gaugeStyle(AccessoryCircularGaugeStyle())
                            .tint(Gradient(colors: [Color.blue, Color.red]))
                            Text(device.name)
                                .font(.subheadline)
                        }
                        .padding()
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
// Unten Schloss
            HStack {
                ForEach(devices) { device in
                    if device.type == .lock {
                        VStack {
                            Image(systemName: "lock.shield.fill")
                                .imageScale(.large)
                                .foregroundStyle(device.isLocked ? .red : .green)
                            Text(device.name)
                                .font(.subheadline)
                        }
                        .padding()
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .padding()
        .background(LinearGradient(gradient: Gradient(colors: [Color(.systemMint), Color(.systemGray4), Color(.systemGray5)]),startPoint: .top, endPoint: .bottom))
        .cornerRadius(15)
    }
}

#Preview {
    RoomView(devices: [
        SmartDevice(name: "L1", type: .light),
        SmartDevice(name: "L2", type: .light, isOn: true),
        SmartDevice(name: "T1", type: .lock),
        SmartDevice(name: "T2", type: .lock, isLocked: false),
        SmartDevice(name: "TH1", type: .thermostat)
    ], active: .constant(true))
}

