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
            HStack{
                Spacer()
                TextField("Gerät hinzufügen...", text: $input)
                    .frame(maxWidth: .infinity)
                    .padding(10)
                    .background(Color.white)
                    .cornerRadius(15)
                    .overlay(RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.black, lineWidth: 2))

                Picker("", selection: $selectedDeviceType) {
                    ForEach(DeviceType.allCases) { device in
                        Text(device.rawValue).tag(device)
                    }
                }
                .pickerStyle(MenuPickerStyle())
                .padding(.horizontal,3)
            }
            .padding(.bottom, 10)
            Button(action: {
                let newDevice = SmartDevice(name: input, type: selectedDeviceType)
                devices.append(newDevice)
                input = ""
            }, label: {
                    Text("hinzufügen")
                    .frame(width: 345, height: 45)
                    .background(Color(red: 0.3, green: 0.7, blue: 0.9))
                    .foregroundColor(.black)
                    .cornerRadius(13)
                    .overlay(RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.black, lineWidth: 2))
                    .padding(2)
            })
            Text(textoutput)
            Spacer()
            List {
                ForEach($devices) { $device in
                    HStack {
                        Text(device.name)
                        Spacer()
                        Text(device.type.rawValue)
                            .foregroundColor(.black)
                        Spacer()
                        Toggle("", isOn: $device.isOn)
                            .labelsHidden()
                            .tint(.blue)
                    }
                    .padding(.vertical, 10)
                    .padding(.horizontal, 10)
                    .cornerRadius(15)
                }
            }
            .cornerRadius(15)
            .overlay(RoundedRectangle(cornerRadius: 15)
            .stroke(Color.black, lineWidth: 2))

            if roomViewActive{
                RoomView(active: $roomViewActive)
                    .frame(width: 330, height: 420)
                    .padding()
                    .border(Color.black)
            }
            Toggle("Room Showcase", isOn: $roomViewActive)
                .tint(.blue)
            }
        .padding(.horizontal, 20)
        .background(LinearGradient(gradient: Gradient(colors: [Color(.systemGray5), Color(.systemGray4), Color(red: 0.1, green: 0.6, blue: 0.9)]), startPoint: .top, endPoint: .bottom))

    }
}

#Preview {
    SmartHomeView()
}

