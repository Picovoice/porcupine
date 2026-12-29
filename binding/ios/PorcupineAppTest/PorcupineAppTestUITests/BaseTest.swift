//
//  Copyright 2022-2025 Picovoice Inc.
//  You may not use this file except in compliance with the license. A copy of the license is located in the "LICENSE"
//  file accompanying this source.
//  Unless required by applicable law or agreed to in writing, software distributed under the License is distributed on
//  an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License for the
//  specific language governing permissions and limitations under the License.
//

import XCTest

import Porcupine

class BaseTest: XCTestCase {

    let accessKey: String = "Tw4jothrMMLyRYQ793yD/XF3DeithcbeNVsYlNN0Dc1vY26suWNOkg=="
    let device: String = "cpu:1"

    override func setUp() {
        super.setUp()
        continueAfterFailure = false
    }

    func processFile(p: Porcupine, testAudioURL: URL) throws -> [Int32] {
        let data = try Data(contentsOf: testAudioURL)
        var index = 12

        while index + 8 <= data.count {
            let size = Int(UInt32(data[index + 4]) |
                           UInt32(data[index + 5]) << 8 |
                           UInt32(data[index + 6]) << 16 |
                           UInt32(data[index + 7]) << 24)

            if data[index..<index + 4] == Data("data".utf8) {
                index += 8
                break
            }

            index += 8 + size + size % 2
        }
        
        let frameLengthBytes = Int(Porcupine.frameLength) * 2
        var pcmBuffer = [Int16](repeating: 0, count: Int(Porcupine.frameLength))
        var results: [Int32] = []

        while index + frameLengthBytes < data.count {
            _ = pcmBuffer.withUnsafeMutableBytes {
                data.copyBytes(to: $0, from: index..<(index + frameLengthBytes))
            }
            let keywordIndex: Int32 = try p.process(pcm: pcmBuffer)
            if keywordIndex >= 0 {
                results.append(keywordIndex)
            }

            index += frameLengthBytes
        }
        return results
    }

    func getFilePath(bundle: Bundle, forResource: String, ofType: String, inDirectory: String) -> String? {
        if ofType == "ppn" || ofType == "wav" || ofType == "pv" {
            let encoded = forResource.precomposedStringWithCanonicalMapping
                .data(using: .utf8)?.base64EncodedString()
                .replacingOccurrences(of: "+", with: "-")
                .replacingOccurrences(of: "/", with: "_")
            return bundle.path(forResource: encoded, ofType: ofType, inDirectory: inDirectory)
        }

        return bundle.path(forResource: forResource, ofType: ofType, inDirectory: inDirectory)
    }

    func getFileURL(bundle: Bundle, forResource: String, withExtension: String, subdirectory: String) -> URL? {
        if withExtension == "ppn" || withExtension == "wav" || withExtension == "pv" {
            let encoded = forResource.data(using: .utf8)?.base64EncodedString()
                .replacingOccurrences(of: "+", with: "-")
                .replacingOccurrences(of: "/", with: "_")
            return bundle.url(forResource: encoded, withExtension: withExtension, subdirectory: subdirectory)
        }

        return bundle.url(forResource: forResource, withExtension: withExtension, subdirectory: subdirectory)
    }
}
