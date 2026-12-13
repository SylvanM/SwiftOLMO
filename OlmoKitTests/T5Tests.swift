//
//  T5Tests.swift
//  SwiftOLMO
//
//  Created by Sylvan Lee Martin on 12/13/26.
//

import Testing
import Foundation
import MLX
@testable import OlmoKit

/// Uses Google's T5 tensors to just make sure our stuff works a little bit
struct T5Tests {
    
    /// Relative URL to where the T5 tensors are stored!
    static let t5TensorFile = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent()
        .deletingLastPathComponent()
        .appending(path: "weights/small_tests/t5-small.safetensors")
    
    /// The T5 encoder block is apparently just a feed-forward neural net with no biases, which
    /// means that it fits our `MLP` class which means we can use it for testing!
    @Test(.enabled(if: FileManager.default.fileExists(atPath: t5TensorFile.path())))
    func testT5EncoderFeedForwardLayer() throws {
        let weights = try loadArrays(url: Self.t5TensorFile)
        
        let prefix = "encoder.block.0.layer.1.DenseReluDense"
        
        // Some new syntax Claude taught me, but apparently MLX only loads the weights lazily, so
        // we don't load ALL the weights, we only load what we need right here.
        let wi = try #require(weights["\(prefix).wi.weight"])
        let wo = try #require(weights["\(prefix).wo.weight"])
        
        print(wi)
    }
    
}
