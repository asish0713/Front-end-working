import SwiftUI

// SwiftUI View for Native UI Testing
struct NativeSwiftUIView: View {
    let title: String
    let message: String
    @State private var counter = 0
    @State private var textInput = ""
    @State private var isToggleOn = false
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 8) {
                        Text("📱 iOS SwiftUI")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.blue)
                        
                        Text(title)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.primary)
                        
                        if !message.isEmpty {
                            Text(message)
                                .font(.body)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                        }
                    }
                    .padding(.top)
                    
                    // Counter Section
                    VStack(spacing: 16) {
                        Text("Interactive Counter")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        Text("\(counter)")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.blue)
                        
                        HStack(spacing: 16) {
                            Button(action: { counter -= 1 }) {
                                Image(systemName: "minus.circle.fill")
                                    .font(.title)
                                    .foregroundColor(.red)
                            }
                            
                            Button(action: { counter += 1 }) {
                                Image(systemName: "plus.circle.fill")
                                    .font(.title)
                                    .foregroundColor(.green)
                            }
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Input Section
                    VStack(spacing: 16) {
                        Text("Text Input")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        TextField("Enter some text...", text: $textInput)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding(.horizontal)
                        
                        if !textInput.isEmpty {
                            Text("You typed: \(textInput)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Toggle Section
                    VStack(spacing: 16) {
                        Text("Toggle Switch")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        Toggle("Enable Feature", isOn: $isToggleOn)
                            .padding(.horizontal)
                        
                        Text(isToggleOn ? "Feature is ON" : "Feature is OFF")
                            .font(.caption)
                            .foregroundColor(isToggleOn ? .green : .red)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Info Section
                    VStack(spacing: 16) {
                        Text("Native iOS SwiftUI Features")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            FeatureRow(icon: "swift", text: "SwiftUI Framework")
                            FeatureRow(icon: "iphone", text: "Native iOS Components")
                            FeatureRow(icon: "gear", text: "System Integration")
                            FeatureRow(icon: "paintbrush", text: "Custom Animations")
                            FeatureRow(icon: "network", text: "Platform APIs")
                            FeatureRow(icon: "keyboard", text: "Native Input")
                        }
                    }
                    .padding()
                    .background(Color(.systemBlue).opacity(0.1))
                    .cornerRadius(12)
                    
                    // Action Buttons
                    VStack(spacing: 12) {
                        Button("Reset Counter") {
                            counter = 0
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.orange)
                        
                        Button("Clear Text") {
                            textInput = ""
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.purple)
                        
                        Button("Close Native UI") {
                            dismiss()
                        }
                        .buttonStyle(.bordered)
                        .foregroundColor(.secondary)
                    }
                    .padding(.top)
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 20)
            Text(text)
                .font(.caption)
                .foregroundColor(.primary)
            Spacer()
        }
    }
}
