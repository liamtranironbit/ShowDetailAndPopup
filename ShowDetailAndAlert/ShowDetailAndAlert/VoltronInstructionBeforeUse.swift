//
//  VoltronInstructionBeforeUse.swift
//  ShowDetailAndAlert
//
//  Created by Trần Chí Thiện on 28/2/26.
//

import SwiftUI

struct VoltronInstructionBeforeUse: View {
    @Environment(\.dismiss) private var dismiss
    @State private var isAgreed = false

    var body: some View {
        VStack(spacing: 0) {
            // Content
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Description text
                    Text("Please read and agree the instructions before you use the device.")
                        .font(.system(size: 16))
                        .foregroundColor(.primary)

                    // Checkbox card
                    HStack(alignment: .top, spacing: 12) {
                        // Checkbox
                        Button {
                            isAgreed.toggle()
                        } label: {
                            Image(systemName: isAgreed ? "checkmark.square.fill" : "square")
                                .font(.system(size: 22))
                                .foregroundColor(isAgreed ? .blue : .gray)
                        }

                        // Confirm text with link
                        Text("I confirm that I have read the ")
                            .font(.system(size: 16))
                            .foregroundColor(.primary)
                        +
                        Text("Before Use Instructions")
                            .font(.system(size: 16))
                            .foregroundColor(.blue)
                    }
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray6))
                    )
                }
                .padding(.horizontal, 16)
                .padding(.top, 24)
            }

            // Bottom button
            VStack {
                Button {
                    // Action
                } label: {
                    Text("I Agree")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(
                            RoundedRectangle(cornerRadius: 25)
                                .fill(Color(red: 0.05, green: 0.1, blue: 0.2))
                        )
                }
                .opacity(isAgreed ? 1.0 : 0.6)
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 16)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Instructions before use")
                    .font(.system(size: 17, weight: .semibold))
            }
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 17, weight: .medium))
                        Text("Back")
                            .font(.system(size: 17))
                    }
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 22))
                        .foregroundColor(.gray)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    NavigationStack {
        VoltronInstructionBeforeUse()
    }
}
