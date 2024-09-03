import SwiftUI

struct SmartHomeView: View {
    
    @State var input: String = ""
    @State var textoutput: String = ""
    @State var roomViewActive = false
    @State var devices: [SmartDevice] = [
    SmartDevice(name: "Wohnzimmerlicht", type: .light),
    SmartDevice(name: "Heizung", type: .thermostat),
    SmartDevice(name: "Haustür", type: .lock)]
    
    var body: some View {
        
        VStack{
            HStack{
                Spacer()
                TextField("Text hier eingeben...", text: $input)
                    .padding(10)
                    .border(.black, width: 2)
                    .background(Color.white)
                    .cornerRadius(17)
                Button(action: { textoutput = input
                }, label: 
                        { Image(systemName: "plus.app")
                        .resizable()
                        .frame(width: 40, height: 40)
                        .cornerRadius(10)
                        .border(.black, width: 1)
                        .cornerRadius(5)
                        .padding(2)
                })
            }
            Text(textoutput)
            Spacer()
            List {
                ForEach($devices, id: \.self) { $device in
                    HStack {
                        Text(device.name)
                        Spacer()
                        Text(device.type.rawValue)
                            .foregroundColor(.black)
                    }
                    .padding(.vertical, 10)
                    .padding(.horizontal, 10)
                }
                
            }
            if roomViewActive{
                RoomView(active: $roomViewActive)
                    .frame(width: 330, height: 420)
                    .padding()
                    .border(Color.black)
            }
            Toggle("Room Showcase", isOn: $roomViewActive)
                .tint(.blue)
            }
        .padding(.horizontal, 30)

        
        .background(LinearGradient(gradient: Gradient(colors: [Color(red: 0.1, green: 0.2, blue: 0.6), Color(.systemGray4), Color(.systemGray5)]),startPoint: .top,endPoint: .bottom))
        
    }
}

#Preview {
    SmartHomeView()
}
