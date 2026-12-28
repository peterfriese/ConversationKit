//
// AIChatDemoApp.swift
// AIChatDemo
//
// Created by Peter Friese on 07.07.25.
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import SwiftUI
import Firebase

@main
struct AIChatDemoApp: App {
  init() {
    if FirebaseApp.app() == nil,
       let plistPath = Bundle.main.path(forResource: "GoogleService-Info", ofType: "plist"),
       let options = FirebaseOptions(contentsOfFile: plistPath)
    {
      FirebaseApp.configure(options: options)
    }
  }

  var body: some Scene {
    WindowGroup {
      TabView {
        FoundationModelChatView()
          .tabItem {
            Label("On-Device", systemImage: "cpu")
          }

        FirebaseAILogicChatView()
          .tabItem {
            Label("Cloud", systemImage: "cloud")
          }

        FirebaseAILogicChatWithMetadataView()
          .tabItem {
            Label("Metadata", systemImage: "chart.bar.doc.horizontal")
          }
      }
    }
  }
}
