import SwiftUI

struct SmartHomeView: View {
    
    @State var input: String = ""
    @State var textoutput: String = ""
    @State var roomViewActive = false
    @State var selectedDeviceType: DeviceType = .light
    @State var devices: [SmartDevice] = [
    SmartDevice(name: "Wohnzimmerlicht", type: .light),
    SmartDevice(name: "Heizung", type: .thermostat),
    SmartDevice(name: "Haustür", type: .lock)]

    var body: some View {
        
        VStack{
// Textfeld
            HStack{
                TextField("Gerät hinzufügen...", text: $input)
                    .frame(width: 215, height: 25)
                    .padding(10)
                    .background(Color.white)
                    .cornerRadius(15)
                    .overlay(RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.black, lineWidth: 2))

// Gerätetyp Picker
                Picker("Gerätetyp", selection: $selectedDeviceType) {
                    ForEach(DeviceType.allCases) { device in
                            Text(device.rawValue).tag(device)
                        
                    }
                }
                .frame(height: 42)
                .pickerStyle(MenuPickerStyle())
                .padding(.horizontal,3)
                .background(Color.white)
                .cornerRadius(10)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.black, lineWidth: 2))
        
            }
            
            .padding(.bottom, 10)
// Hinzufügen Button
            Button(action: {
                let newDevice = SmartDevice(name: input, type: selectedDeviceType)
                devices.append(newDevice)
                input = ""
            }, label: {
                    Text("hinzufügen")
                    .frame(width: 345, height: 45)
                    .background(Color.mint)
                    .foregroundColor(.black)
                    .cornerRadius(13)
                    .overlay(RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.black, lineWidth: 2))
                    .padding(2)
            })
            Text(textoutput)
            Spacer()
// Geräte-Liste
            List {
                ForEach($devices) { $device in
                    SmartDeviceView(device: $device)
                }
            }
 /*                       Spacer()
// Remove-Button
                        Button(action: {
                            removeDevice(device)
                        }) {
                            Image(systemName: "xmark.bin")
                                .padding()
                                .foregroundColor(.red)
                        }
                    }
                    .padding(.vertical, 10)
                    .padding(.horizontal, 10)
                    .cornerRadius(15)
                }
            }
  */
            .cornerRadius(15)
            .overlay(RoundedRectangle(cornerRadius: 15)
            .stroke(Color.black, lineWidth: 2))
// RoomView-Ansicht
            if roomViewActive {
                RoomView(devices: devices, active: $roomViewActive)
                    .frame(width: 350, height: 330)
                    .cornerRadius(15)
                    .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color.black, lineWidth: 2))
                    .padding()
            }
// RoomView-Toggle
            Toggle("Room Showcase", isOn: $roomViewActive)
                .tint(.mint)
                .padding(.horizontal, 10)

            }
        .padding(.horizontal, 20)
        .background(LinearGradient(gradient: Gradient(colors: [Color(.systemMint), Color(.systemGray4), Color(.systemGray5)]),startPoint: .top,endPoint: .bottom))

    }
// Remove-Func
func removeDevice(_ device: SmartDevice) {
           devices.removeAll { $0.id == device.id }
       }
}

#Preview {
    SmartHomeView()
}
