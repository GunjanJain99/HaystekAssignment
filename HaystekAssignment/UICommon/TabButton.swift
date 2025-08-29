


import SwiftUI

struct TabButton: View {
    @State var title: String = "Title"
    @State var icon: String = "store_tab"
    var isSelect: Bool = false
    var didSelect: ( ()->() )
    
    var body: some View {
        Button {
            debugPrint("Tab Button Tap")
            didSelect()
        } label: {
            VStack{
                Image(icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 25, height: 25)
                
                Text(title)
                    .font(.custom("Ubuntu-Medium", size: 14))
            }
        }
        .foregroundColor( isSelect ? .primary : .black )
        .frame(minWidth:0, maxWidth: .infinity)
    }
}

#Preview {
    TabButton{
        print("Test")
    }
}
